import 'package:base_module/base/base_controller.dart';
import 'package:base_module/base_module.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/route_names.dart';

class SignInController extends BaseController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  RxBool obscureText = true.obs;
  RxBool biometricEnabled = false.obs;

  void togglePassword() {
    obscureText.value = !obscureText.value;
  }

  void toggleBiometric(bool value) {
    biometricEnabled.value = value;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}