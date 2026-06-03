import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

SizedBox spaceHeight(double height) {
  return SizedBox(height: height);
}

SizedBox spaceWidth(double width) {
  return SizedBox(width: width);
}

Widget buildDashboardHeader({
  required String title,
  required String subtitle,
  required IconData icon,
  Widget? trailing,
  Widget? child,
}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
    decoration: const BoxDecoration(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(28),
        bottomRight: Radius.circular(28),
      ),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.gradientStart,
          AppColors.gradientMiddle,
          AppColors.gradientEnd,
        ],
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            spaceWidth(15),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withOpacity(.9),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            Spacer(),
            ? trailing
          ],
        ),

        spaceHeight(10),

        if (child != null) ...[spaceHeight(20), child],
      ],
    ),
  );
}
