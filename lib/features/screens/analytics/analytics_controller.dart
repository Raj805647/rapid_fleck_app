import 'package:base_module/base/base_controller.dart';
import 'package:get/get.dart';

class AnalyticsController extends BaseController {
  RxInt selectedRange = 1.obs;

  void changeRange(int index) {
    selectedRange.value = index;
  }
}