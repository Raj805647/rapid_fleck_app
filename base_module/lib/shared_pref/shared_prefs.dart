import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../app_models/verify_otp_response.dart';

class SharedPrefs {
  static const String _userIdKey = 'userId';
  static const String _isLoggedInKey = 'isLoggedIn';
  static const String _isSuperAdminKey = 'isSuperAdminKey';
  static const String _oneSignal = 'OneSignal';
  static const String _userType = 'userType';
  static const String _token = 'token';
  static const String _userData = 'userData';
  static const String _addressData = 'addressData';
  static const String _currentStep = '_currentStep';
  static const String _isBasicProfileDone = 'isBasicProfileDone';
  static const String _initialProfileKey = 'initialProfileKey';
  var cacheToken = '';


  init() async {
    cacheToken = await getUserToken()??"";
  }

  Future<void> setUserId(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userIdKey, userId);
  }

  Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userIdKey);
  }

  // 0 nothing ,1 added profile details,2 added Society Registration, 3 Addede House / Apartment ,4 Add Society Members, 5 done
  Future<void> setInitialSteps(int currentStep) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_currentStep, currentStep);
  }

  Future<int?> getInitialSteps() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_currentStep);
  }




  Future<void> setBasicProfileStatus(bool isBasicProfileDone) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isBasicProfileDone, isBasicProfileDone);
  }

  Future<bool?> getBasicProfileStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isBasicProfileDone);
  }


  Future<void> setToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_token, token);
  }

  Future<String?> getUserToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_token);
  }

  // IsLoggedIn
  Future<void>  setInitialProfileDone(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_initialProfileKey, value);
  }

  Future<bool> getInitialProfileDone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_initialProfileKey) ?? false;
  }

  Future<void> setOneSignalId(String? userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_oneSignal, userId ?? '');
  }

  getOneSignalId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_oneSignal);
  }

  Future<void> setUserType(String? userType) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userType, userType ?? '');
  }

  getUserType() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userType);
  }

  // Save user data
  Future<void> setUserData(VerifyOtpResponse? user) async {
    if (user == null) return; // prevent saving null user
    final prefs = await SharedPreferences.getInstance();

    // Convert model to JSON string safely
    final jsonString = jsonEncode(user.toJson());

    await prefs.setString(_userData, jsonString);
  }

  // Retrieve user data
  Future<VerifyOtpResponse?> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_userData);

    // Check if data exists
    if (jsonString == null || jsonString.isEmpty) {
      print('⚠️ No user data found in SharedPreferences');
      return null;
    }

    try {
      final jsonMap = jsonDecode(jsonString);
      return VerifyOtpResponse.fromJson(jsonMap);
    } catch (e) {
      print('❌ Error decoding user data: $e');
      return null;
    }
  }

  // IsLoggedIn
  Future<void> setIsLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, value);
  }

  Future<bool> getIsLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  // IsLoggedIn
  Future<void> setIsSuperAdmin(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isSuperAdminKey, value);
  }

  Future<bool> getSuperAdmin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isSuperAdminKey) ?? false;
  }


  Future<void> saveKeysForCall(Map<String, dynamic> data, {required bool taskDone}) async {
    final prefs = await SharedPreferences.getInstance();

    // Use null-aware checks to avoid runtime errors
    if (data.containsKey('navigateToCall') && data['navigateToCall'] is bool) {
      await prefs.setBool('navigateToCall', data['navigateToCall']);
    }

    if (!taskDone) {
      if (data['callerName'] != null) {
        await prefs.setString('callerName', data['callerName']);
      }
      if (data['channelName'] != null) {
        await prefs.setString('channelName', data['channelName']);
      }
      if (data['callerId'] != null) {
        await prefs.setString('callerId', data['callerId']);
      }
      if (data['receiverId'] != null) {
        await prefs.setString('receiverId', data['receiverId']);
      }
    }
  }


  Future<Map<String, dynamic>> getKeysForCall() async {
    final prefs = await SharedPreferences.getInstance();

    final navigateToCall = prefs.getBool('navigateToCall');
    final callerName = prefs.getString('callerName');
    final channelName = prefs.getString('channelName');
    final callerId = prefs.getString('callerId');
    final receiverId = prefs.getString('receiverId');
    return {
      'callerName': callerName,
      'channelName': channelName,
      'callerId': callerId,
      'receiverId': receiverId,
      'navigateToCall': navigateToCall,
    };
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
