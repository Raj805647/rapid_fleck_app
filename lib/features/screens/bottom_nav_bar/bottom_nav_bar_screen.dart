import 'dart:ui';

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
        () => Stack(
      children: [
        IndexedStack(
          index: controller.currentIndex.value,
          children: pages,
        ),

        // Blur Overlay
        AnimatedOpacity(
          duration: const Duration(milliseconds: 300),
          opacity: controller.isSelected.value ? 1 : 0,
          child: controller.isSelected.value
              ? BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 4,
              sigmaY: 4,
            ),
            child: Container(
              color: Colors.black.withOpacity(0.3),
            ),
          )
              : const SizedBox(),
        ),

        // Feature Menu Animation
        AnimatedPositioned(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutBack,
          bottom: controller.isSelected.value ? 100 : 50,
          left: 140,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            opacity: controller.isSelected.value ? 1 : 0,
            child: _buildAppFeature(),
          ),
        ),
      ],
    ),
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
              padding: selected
                  ? const EdgeInsets.all(12)
                  : EdgeInsets.symmetric(vertical: 8),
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
    return Obx(
      () => GestureDetector(
        onTap: () => controller.isSelected.value = !controller.isSelected.value,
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
          child: Icon(
            controller.isSelected.value ? Icons.close : Icons.add,
            color: Colors.white,
            size: 30,
          ),
        ),
      ),
    );
  }

  Widget _buildAppFeature() {
    return Column(
      children: [
        buildContentData(
          icon: Icons.auto_awesome,
          iconColor: Colors.blueAccent,
          text: 'AI Caption',
        ),
        spaceHeight(8),

        buildContentData(
          icon: Icons.schedule_send,
          iconColor: Colors.deepOrange,
          text: 'Schedule',
        ),
        spaceHeight(8),

        buildContentData(
          icon: Icons.cloud_upload_rounded,
          iconColor: Colors.green,
          text: 'Upload',
        ),
        spaceHeight(8),

        buildContentData(
          icon: Icons.image_search_rounded,
          iconColor: Colors.deepPurple,
          text: 'AI Image',
        ),
      ],
    );
  }

  Widget buildContentData({
    required IconData icon,
    required Color iconColor,
    required String text,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadiusGeometry.circular(12),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        spaceWidth(20),
        CircleAvatar(
          backgroundColor: iconColor,
          child: IconButton(
            onPressed: () {},
            icon: Icon(icon, color: Colors.white, size: 15),
          ),
        ),
      ],
    );
  }
}
