import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

Widget onboardingBackground() {
  return Stack(
    children: [
      /// Main Gradient
      Container(
        decoration: const BoxDecoration(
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
      ),

      /// Top Glow
      Positioned(
        top: -120,
        left: -100,
        child: Container(
          width: 280,
          height: 280,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(.08),
          ),
        ),
      ),

      /// Right Glow
      Positioned(
        top: 150,
        right: -80,
        child: Container(
          width: 220,
          height: 220,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(.06),
          ),
        ),
      ),

      /// Bottom Glow
      Positioned(
        bottom: -120,
        left: -80,
        child: Container(
          width: 300,
          height: 300,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(.05),
          ),
        ),
      ),

      /// Dark Overlay
      Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withOpacity(.05),
              Colors.transparent,
              Colors.black.withOpacity(.10),
            ],
          ),
        ),
      ),
    ],
  );
}