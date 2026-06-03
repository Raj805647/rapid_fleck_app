import 'package:base_module/base/base_controller.dart';
import 'package:get/get.dart';

class CalendarController extends BaseController {
  Rx<DateTime> currentMonth = DateTime(2026, 4).obs;

  Rx<DateTime> selectedDate = DateTime(2026, 4, 10).obs;

  void previousMonth() {
    currentMonth.value = DateTime(
      currentMonth.value.year,
      currentMonth.value.month - 1,
    );
  }

  void nextMonth() {
    currentMonth.value = DateTime(
      currentMonth.value.year,
      currentMonth.value.month + 1,
    );
  }

  void selectDate(DateTime date) {
    selectedDate.value = date;
  }
}