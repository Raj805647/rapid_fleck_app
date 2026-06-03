import 'package:base_module/base/base_controller.dart';
import 'package:base_module/base_module.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/route_names.dart';

class SignUpController extends BaseController {
  final PageController pageController = PageController();

  RxInt currentStep = 0.obs;

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final companyController = TextEditingController();

  RxBool obscurePassword = true.obs;

  RxString selectedIndustry = ''.obs;
  RxString selectedTimezone = ''.obs;



  void nextStep() {
    if (currentStep.value < 1) {
      currentStep.value++;

      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      navigateTo(RouteNames.bottomNavigationScreen);
    }
  }

  void togglePassword() {
    obscurePassword.toggle();
  }

  @override
  void onClose() {
    pageController.dispose();

    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    companyController.dispose();

    super.onClose();
  }
}