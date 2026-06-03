import 'dart:io';

import 'package:get/get.dart';

import '../helper/config.dart';
import '../helper/constants.dart';
import 'api_service.dart';
import 'base_repository.dart';

class AuthRepository extends BaseRepository {
  final ApiService _apiService = Get.put(ApiService(baseUrl: AppConfig.apiProdUrl));

  /// Send OTP

}
