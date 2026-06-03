
import 'base_model.dart';

class VerifyOtpResponse extends BaseModel {
  VerifyOtpResponse({
    super.status,
    super.message,
    this.data,
  });

  VerifyOtpResponse.fromJson(dynamic json,{String? rawResponse}): super.fromJson(json, rawResponse: rawResponse)  {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? UserData.fromJson(json['data']) : null;
  }

  UserData? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }
}

class UserData {
  UserData({
    this.user,
    this.next,
  });

  UserData.fromJson(dynamic json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    next = json['next'];
  }

  User? user;
  String? next;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (user != null) {
      map['user'] = user?.toJson();
    }
    map['next'] = next;
    return map;
  }
}

class User {
  User({
    this.id,
    this.roleId,
    this.name,
    this.mobile,
    this.username,
    this.email,
    this.emailVerifiedAt,
    this.profile,
    this.userPhoto,
    this.gender,
    this.dob,
    this.status,
    this.fcmToken,
    this.otp,
    this.token,
    this.createdAt,
    this.updatedAt,
  });

  User.fromJson(dynamic json) {
    id = asString(json['id']);
    roleId = asString(json['role_id']);
    name = asString(json['name']);
    mobile = asString(json['mobile']);
    username = asString(json['username']);
    email = asString(json['email']);
    emailVerifiedAt = asString(json['email_verified_at']);
    profile = asString(json['profile']);
    userPhoto = asString(json['user_photo']);
    gender = asString(json['gender']);
    dob = asString(json['dob']);
    status = asString(json['status']);
    fcmToken = asString(json['fcm_token']);
    otp = asString(json['otp']);
    token = asString(json['token']);
    createdAt = asString(json['created_at']);
    updatedAt = asString(json['updated_at']);
  }

  String? id;
  String? roleId;
  String? name;
  String? mobile;
  String? username;
  String? email;
  String? emailVerifiedAt;
  String? profile;
  String? userPhoto;
  String? gender;
  String? dob;
  String? status;
  String? fcmToken;
  String? otp;
  String? token;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['role_id'] = roleId;
    map['name'] = name;
    map['mobile'] = mobile;
    map['username'] = username;
    map['email'] = email;
    map['email_verified_at'] = emailVerifiedAt;
    map['profile'] = profile;
    map['user_photo'] = userPhoto;
    map['gender'] = gender;
    map['dob'] = dob;
    map['status'] = status;
    map['fcm_token'] = fcmToken;
    map['otp'] = otp;
    map['token'] = token;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }
}
