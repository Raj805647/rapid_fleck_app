import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

import '../shared_pref/shared_prefs.dart';
import 'base_repository.dart';

class ApiService {
  final String baseUrl;

  ApiService({required this.baseUrl});

  /// Generic GET request
  Future<http.Response> getRequest(
      String path, {
        Map<String, String>? headers,
        Map<String, dynamic>? queryParams,
      }) async {
    final uri = Uri.parse('$baseUrl$path').replace(queryParameters: queryParams?.map((k, v) => MapEntry(k, v.toString())));
    try {
      final response = await http.get(uri, headers: headers);
      handleTokenExpiry(response);
      _logResponse('GET', uri.toString(), null, response);
      return response;
    } catch (e, st) {
      print('GET request error: $e\nStackTrace: $st');
      rethrow;
    }
  }

  /// Generic POST request
  Future<http.Response> postRequest(
      String path,
      {Map<String, dynamic>? body, Map<String, String>? headers}
      ) async {
    final uri = Uri.parse('$baseUrl$path');
    try {
      final response = await http.post(
        uri,
        headers: headers ?? {'Content-Type': 'application/json'},
        body: body != null ? jsonEncode(body) : null,
      );
      handleTokenExpiry(response);
      _logResponse('POST', uri.toString(), body, response);
      return response;
    } catch (e, st) {
      print('POST request error: $e\nStackTrace: $st');
      rethrow;
    }
  }

  /// Multipart / file upload
  Future<http.Response> postMultipart(
      String path, {
        Map<String, String?>? fields,
        Map<String, File?>? files,
        Map<String, String>? headers,
      }) async {
    final uri = Uri.parse('$baseUrl$path');
    final request = http.MultipartRequest('POST', uri);
    if (fields != null) {
      request.fields.addAll(
        fields.map((key, value) => MapEntry(key, value ?? '')),
      );
    }
    if (files != null) {
      for (var entry in files.entries) {
        if(entry.value != null){
          request.files.add(await http.MultipartFile.fromPath(entry.key, entry.value!.path));
        }

      }
    }

    if (headers != null) request.headers.addAll(headers);
    try {
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      handleTokenExpiry(response);
      _logResponse('POST Multipart', uri.toString(), fields, response);
      return response;
    } catch (e, st) {
      print('Multipart request error: $e\nStackTrace: $st');
      rethrow;
    }
  }

  /// Generic wrapper to call any API and parse Result<T>
  Future<Result<T>> callApi<T>(
      Future<http.Response> Function() apiCall,
      T Function(dynamic) fromJson,
      ) async {
    try {
      final response = await apiCall();
      final wrappedResponse = Response(
        statusCode: response.statusCode,
        bodyString: response.body,
      );
      return BaseRepository().handleResponse(wrappedResponse, fromJson);
    } catch (e, st) {
      return Result.failure(
        'Network or HTTP error: $e',
        debugMessage: 'StackTrace: $st',
      );
    }
  }

  void handleTokenExpiry(http.Response response) {
    try {
      final body = json.decode(response.body);
      if (body is Map && body['message'] == 'Token Expired..!') {
        final sharedPrefs = SharedPrefs();
        sharedPrefs.clear();
        Navigator.pushNamedAndRemoveUntil(Get.context!, '/loginScreen', (route) => false);
      }
    } catch (e) {
      // Ignore JSON parsing errors (non-JSON response)
    }
  }

  /// Logging helper
  void _logResponse(String method, String url, dynamic requestBody, http.Response response) {
    print('--- $method $url ---');
    if (requestBody != null) print('Request body: $requestBody');
    print('Status code: ${response.statusCode}');
    print('Response body: ${response.body}');
    print('-----------------------');
  }
}