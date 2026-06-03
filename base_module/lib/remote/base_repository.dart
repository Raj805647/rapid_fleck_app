import 'dart:convert';

import 'package:get/get.dart';

import '../helper/logs_print.dart';
import '../shared_pref/shared_prefs.dart';

class Result<T> {
  final T? data;
  final String? errorMessage;
  final int? statusCode;
  final String? debugMessage; // <-- new

  Result.success(this.data)
      : errorMessage = null,
        statusCode = null,
        debugMessage = null;

  Result.failure(this.errorMessage, {this.statusCode, this.debugMessage}) : data = null;

  bool get isSuccess => data != null;
}


class BaseRepository {
  static const int BAD_REQUEST = 400;
  static const int UNAUTHORIZED = 401;
  static const int FORBIDDEN = 403;
  static const int NOT_FOUND = 404;
  static const int INTERNAL_SERVER_ERROR = 500;
  static const int SERVICE_UNAVAILABLE = 503;
  static const int PARSE_FAILURE = 325;

  var headers = { 'Content-Type': 'application/json'};

/*
    defaultHeaders()   {



    if (token!=null && token.isNotEmpty) {
      headers['Authorization'] = token;
    }
    return headers;
  }
*/


  /// Main method to handle API response
  Result<T> handleResponse<T>(Response response, T Function(dynamic) fromJson) {
    try {
      if (_isValidJson(response.bodyString)) {
        final jsonResponse = _parseJson(response.bodyString!, response.statusCode);

        logMessage(jsonResponse, location: 'handleResponse');

        // Check API business status
        if (jsonResponse is Map<String, dynamic> && jsonResponse['status'] == false) {
          return Result.failure(
            jsonResponse['message'] ?? 'API returned status=false',
            statusCode: response.statusCode,
            debugMessage: 'Raw response: ${response.bodyString}',
          );
        }

        return Result.success(fromJson(jsonResponse));
      } else {
        return Result.failure(
          'Invalid response body or not a JSON string',
          statusCode: response.statusCode,
          debugMessage: 'Raw response: ${response.bodyString}',
        );
      }
    } catch (e, stackTrace) {
      // Any unexpected error
      print('Exception in handleResponse: $e');
      print('StackTrace: $stackTrace');
      print('Raw response: ${response.bodyString}');

      return Result.failure(
        'Unexpected error occurred: $e',
        statusCode: response.statusCode,
        debugMessage: 'StackTrace: $stackTrace\nRaw response: ${response.bodyString}',
      );
    }
  }

  /// Validate JSON
  bool _isValidJson(String? body) {
    if (body == null || body.isEmpty) return false;
    try {
      jsonDecode(body);
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Parse JSON safely
  dynamic _parseJson(String body, int? statusCode) {
    try {
      return jsonDecode(body);
    } catch (e, stackTrace) {
      print('JSON parse error: $e');
      print('StackTrace: $stackTrace');
      print('Raw response: $body');

      throw FormatException('Failed to parse JSON: $e\nRaw response: $body\nStackTrace: $stackTrace');
    }
  }

  /// Build standardized error map (if needed)
  Map<String, dynamic> _buildErrorResponse(String errorMessage, int? statusCode, {String? rawResponse}) {
    String message;
    switch (statusCode) {
      case BAD_REQUEST:
        message = 'Bad Request: The server could not understand the request.';
        break;
      case UNAUTHORIZED:
        message = 'Unauthorized: Authentication is required.';
        break;
      case FORBIDDEN:
        message = 'Forbidden: You do not have permission to access this resource.';
        break;
      case NOT_FOUND:
        message = 'Not Found: The requested resource could not be found.';
        break;
      case INTERNAL_SERVER_ERROR:
        message = 'Internal Server Error: The server encountered an unexpected condition.';
        break;
      case SERVICE_UNAVAILABLE:
        message = 'Service Unavailable: The server is currently unable to handle the request.';
        break;
      case PARSE_FAILURE:
        message = 'Failed to parse response';
        break;
      default:
        message = 'Unexpected error: $errorMessage';
        break;
    }

    return {
      'status': false,
      'message': message,
      'data': null,
      'rawResponse': rawResponse ?? '',
      'statusCode': statusCode,
    };
  }

  Future<Result<T>> postAndParse<T>(
      Future<Response> Function(Map<String, dynamic>) apiCall,
      Map<String, dynamic> data,
      T Function(dynamic) fromJson,
      ) async {
    try {
      final response = await apiCall(data);
      // Log full response for debugging
      print('HTTP status: ${response.statusCode}');
      print('Request data: $data');
      print('Response body: ${response.bodyString}');
      // Delegate parsing to handleResponse
      return handleResponse(response, fromJson);
    } catch (e, stackTrace) {
      // Network or unexpected error (no response received)
      print('Network/Unexpected exception: $e');
      print('StackTrace: $stackTrace');
      print('Request data: $data');
      return Result.failure(
        'Network or unexpected error: $e',
        debugMessage: 'StackTrace: $stackTrace\nRequest data: $data',
      );
    }
  }

}

