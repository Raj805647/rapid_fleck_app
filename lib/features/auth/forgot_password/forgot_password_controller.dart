import 'package:base_module/base/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:rapid_fleck_app/routes/route_names.dart';

class ForgotPasswordController extends BaseController {
  final emailController = TextEditingController();

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  void sendResetLink() {
    navigateTo(RouteNames.bottomNavigationScreen);
  }
}
