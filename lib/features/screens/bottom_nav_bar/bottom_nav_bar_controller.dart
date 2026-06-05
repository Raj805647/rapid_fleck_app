import 'package:base_module/base/base_controller.dart';
import 'package:get/get.dart';

class BottomNavBarController extends BaseController {
  RxBool isSelected = false.obs;
  RxInt currentIndex = 0.obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }
}