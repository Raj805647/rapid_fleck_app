String asString(dynamic value) => value?.toString() ?? '';

class BaseModel {
  bool? status;
  String? message;
  String? rawResponse; // <-- for debugging

  BaseModel({this.status, this.message, this.rawResponse});

  BaseModel.fromJson(dynamic json, {this.rawResponse}) {
    if (json is Map<String, dynamic>) {
      status = json['status'];
      message = json['message'];
    } else {
      // Handle unexpected JSON formats
      status = false;
      message = 'Invalid JSON format';
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'rawResponse': rawResponse,
    };
  }
}
