import 'package:base_module/base/base_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rapid_fleck_app/routes/route_names.dart';

class OnboardingController extends BaseController
    with GetTickerProviderStateMixin {
  late AnimationController animationController;
  late AnimationController indicatorController;

  final PageController pageController = PageController();

  RxInt currentPage = 0.obs;

  @override
  void onInit() {
    super.onInit();

    // Background dots animation
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    // Indicator breathing animation
    indicatorController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  void nextPage() {
    if (currentPage.value < 2) {
      currentPage.value++;
    } else {
      // Navigate to login/home
      navigateTo(RouteNames.signInScreen);
    }
  }

  @override
  void onClose() {
    animationController.dispose();
    indicatorController.dispose();
    pageController.dispose();
    super.onClose();
  }
}
