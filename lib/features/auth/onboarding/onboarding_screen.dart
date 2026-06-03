import 'package:flutter/material.dart';
import 'package:rapid_fleck_app/binding/app_binding.dart';
import 'package:rapid_fleck_app/features/auth/onboarding/onboarding_controller.dart';
import 'package:get/get.dart';
import 'package:rapid_fleck_app/routes/route_names.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_style.dart';
import '../../../core/utils.dart';
import '../../../widget/custom_button.dart';
import '../../../widget/floating dots.dart';
import '../../../widget/help_widget.dart';
import '../../../widget/ui_design.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});
  final controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          onboardingBackground(),
          FloatingDots(animation: controller.animationController),

          SafeArea(
            child: Column(
              children: [
               spaceHeight(80),

                const Text("SmartAuto Post", style: AppTextStyles.title),

                Expanded(
                  child: Center(
                    child: Obx(
                      () => AnimatedSwitcher(
                        duration: const Duration(milliseconds: 700),
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: SlideTransition(
                              position: Tween(
                                begin: const Offset(0.2, 0),
                                end: Offset.zero,
                              ).animate(animation),
                              child: child,
                            ),
                          );
                        },
                        child: _pageContent(
                          key: ValueKey(controller.currentPage.value),
                        ),
                      ),
                    ),
                  ),
                ),

                _indicator(),

               spaceHeight(40),

                _bottomButtons(),

               spaceHeight(40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _indicator() {
    return AnimatedBuilder(
      animation: controller.indicatorController,
      builder: (_, __) {
        final scale = 1 + (controller.indicatorController.value * .3);

        return Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) {
              final active = controller.currentPage.value == index;

              return Transform.scale(
                scale: active ? scale : 1,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  width: active ? 32 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }

  Widget _pageContent({required Key key}) {
    final page = pages[controller.currentPage.value];

    return Column(
      key: key,
      mainAxisSize: MainAxisSize.min,
      children: [
        TweenAnimationBuilder(
          duration: const Duration(milliseconds: 800),
          tween: Tween(begin: 0.8, end: 1.0),
          builder: (_, value, child) {
            return Transform.scale(scale: value, child: child);
          },
          child: Container(
            width: 170,
            height: 170,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(.18),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(.2),
                  blurRadius: 60,
                  spreadRadius: 20,
                ),
              ],
            ),
            child: Icon(
              page['icon'] as IconData,
              color: Colors.white,
              size: 70,
            ),
          ),
        ),

       spaceHeight(60),

        Text(
          page['title'] as String,
          textAlign: TextAlign.center,
          style: AppTextStyles.heading,
        ),

       spaceHeight(20),

        Text(
          page['subtitle'] as String,
          textAlign: TextAlign.center,
          style: AppTextStyles.subtitle,
        ),
      ],
    );
  }

  Widget _bottomButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: () {
              controller.navigateTo(RouteNames.signInScreen);
            },
            child: const Text(
              "Skip",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          Obx(() {
            final isLastPage = controller.currentPage.value == 2;

            return customIconButton(
              text: isLastPage ? "Start" : "Next",
              icon: isLastPage ? Icons.check : Icons.arrow_forward_ios_rounded,
              onTap: controller.nextPage,
            );
          }),
        ],
      ),
    );
  }
}
