import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rapid_fleck_app/widget/help_widget.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_style.dart';
import '../../../widget/ui_design.dart';
import 'calender_controller.dart';

class CalendarScreen extends StatelessWidget {
  CalendarScreen({super.key});

  final controller = Get.put(CalendarController());

  final List<Map<String, dynamic>> upcomingPosts = [
    {
      "date": "12",
      "title": "Thread: AI Marketing Tips",
      "platform": "Threads",
      "time": "10:00 AM",
    },
    {
      "date": "15",
      "title": "Reel: Behind the scenes",
      "platform": "Instagram",
      "time": "6:00 PM",
    },
    {
      "date": "20",
      "title": "Product Update Post",
      "platform": "Facebook",
      "time": "2:00 PM",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            buildDashboardHeader(
              title: "Calendar",
              subtitle: "Manage your content schedule",
              icon: Icons.calendar_month_rounded,
              child: _monthSelector(),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  spaceHeight(16),

                  _calendarCard(),

                  spaceHeight(22),

                  Text(
                    "Upcoming Posts",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),

                  spaceHeight(16),

                  ...upcomingPosts.map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _postCard(
                        e["date"],
                        e["title"],
                        e["platform"],
                        e["time"],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _monthSelector() {
    return Obx(
      () => Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: _cardDecoration(),
        child: Row(
          children: [
            IconButton(
              onPressed: controller.previousMonth,
              icon: const Icon(Icons.chevron_left),
            ),

            Expanded(
              child: Center(
                child: Text(
                  "${_monthName(controller.currentMonth.value.month)} ${controller.currentMonth.value.year}",
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            IconButton(
              onPressed: controller.nextMonth,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }

  Widget _calendarCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Text("Sun"),
              Text("Mon"),
              Text("Tue"),
              Text("Wed"),
              Text("Thu"),
              Text("Fri"),
              Text("Sat"),
            ],
          ),

          spaceHeight(18),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 30,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
            ),
            itemBuilder: (_, index) {
              final day = index + 1;

              return Obx(() {
                final selected = controller.selectedDate.value.day == day;

                return GestureDetector(
                  onTap: () {
                    controller.selectDate(DateTime(2026, 4, day));
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: selected
                              ? const LinearGradient(
                                  colors: [
                                    Color(0xff2E64FE),
                                    Color(0xff7B2EFF),
                                  ],
                                )
                              : null,
                        ),
                        child: Center(
                          child: Text(
                            "$day",
                            style: TextStyle(
                              color: selected ? Colors.white : Colors.black87,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      if (day == 3 ||
                          day == 7 ||
                          day == 15 ||
                          day == 20 ||
                          day == 25)
                        Container(
                          margin: const EdgeInsets.only(top: 3),
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: day.isEven ? Colors.pink : AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                );
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _postCard(String date, String title, String platform, String time) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xffF2F5FA),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Apr", style: TextStyle(fontSize: 10)),
                Text(date, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),

          spaceWidth(12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),

                spaceHeight(4),

                Text(
                  "$platform • $time",
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white.withOpacity(.95),
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.04),
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }

  String _monthName(int month) {
    const months = [
      '',
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return months[month];
  }
}
