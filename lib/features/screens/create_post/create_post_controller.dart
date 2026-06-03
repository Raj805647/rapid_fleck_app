import 'package:base_module/base/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class CreatePostController extends BaseController {
  final keywordController = TextEditingController();
  final captionController = TextEditingController();

  RxString selectedTone = "Professional".obs;
  RxString selectedPlatform = "Instagram".obs;

  RxBool autoPublish = true.obs;

  final tones = [
    "Professional",
    "Friendly",
    "Sales",
    "Educational",
    "Motivational",
  ];

  final platforms = [
    "Facebook",
    "Instagram",
    "LinkedIn",
    "Threads",
    "Google",
  ];

  void changeTone(String tone) {
    selectedTone.value = tone;
  }

  void changePlatform(String platform) {
    selectedPlatform.value = platform;
  }

  void toggleAutoPublish(bool value) {
    autoPublish.value = value;
  }
}