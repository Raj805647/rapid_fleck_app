import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rapid_fleck_app/features/screens/profile/profile_screen.dart';

import '../../../core/theme/app_colors.dart';
import '../../../widget/help_widget.dart';
import '../analytics/analytics_screen.dart';
import '../calender/calender_screen.dart';
import '../create_post/create_post_screen.dart';
import '../home/home_screen.dart';
import 'bottom_nav_bar_controller.dart';

class BottomNavBarScreen extends StatelessWidget {
  BottomNavBarScreen({super.key});

  final controller = Get.put(BottomNavBarController());

  final pages = [
    HomeScreen(),
    CreatePostScreen(),
    const SizedBox(),
    CalendarScreen(),
    AnalyticsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: Obx(
        () =>
            IndexedStack(index: controller.currentIndex.value, children: pages),
      ),

      bottomNavigationBar: _bottomBar(),
    );
  }

  Widget _bottomBar() {
    return Obx(
      () => Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        height: 75,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.08),
              blurRadius: 25,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(index: 0, icon: Icons.home_rounded, label: "Home"),

            _navItem(
              index: 1,
              icon: Icons.create_new_folder_outlined,
              label: "Create",
            ),

            _centerButton(),
            _navItem(
              index: 3,
              icon: Icons.calendar_month_rounded,
              label: "Calendar",
            ),

            _navItem(
              index: 4,
              icon: Icons.bar_chart_rounded,
              label: "Analytics",
            ),
          ],
        ),
      ),
    );
  }

  Widget _navItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final selected = controller.currentIndex.value == index;

    return GestureDetector(
      onTap: () => controller.changeTab(index),
      child: Padding(
        padding: const EdgeInsets.only(top: 8.0),
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: selected ? const EdgeInsets.all(12) : EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.primary.withOpacity(.12)
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: AnimatedScale(
                scale: selected ? 1.15 : 1,
                duration: const Duration(milliseconds: 250),
                child: Icon(
                  icon,
                  color: selected ? AppColors.primary : Colors.grey,
                ),
              ),
            ),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 300),
              style: TextStyle(
                fontSize: selected ? 12 : 11,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? AppColors.primary : Colors.grey.shade600,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }

  Widget _centerButton() {
    return GestureDetector(
      onTap: () {
        Get.bottomSheet(
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Create New",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                spaceHeight(20),

                ListTile(
                  leading: const Icon(Icons.post_add),
                  title: const Text("Create Post"),
                  onTap: () {},
                ),

                ListTile(
                  leading: const Icon(Icons.view_carousel),
                  title: const Text("Create Carousel"),
                  onTap: () {},
                ),

                ListTile(
                  leading: const Icon(Icons.schedule),
                  title: const Text("Schedule Content"),
                  onTap: () {},
                ),
              ],
            ),
          ),
        );
      },
      child: Container(
        width: 60,
        height: 60,
        margin: const EdgeInsets.only(bottom: 25),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [Color(0xff2E64FE), Color(0xff7B2EFF)],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(.4),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }
}
