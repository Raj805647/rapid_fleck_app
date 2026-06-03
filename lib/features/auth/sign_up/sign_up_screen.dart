import 'package:flutter/material.dart';
import 'package:rapid_fleck_app/features/auth/sign_up/sign_up_controller.dart';
import 'package:rapid_fleck_app/routes/route_names.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_style.dart';
import '../../../core/utils.dart';
import '../../../widget/custom_button.dart';
import '../../../widget/custom_textfield.dart';
import '../../../widget/help_widget.dart';
import '../../../widget/ui_design.dart';
import 'package:get/get.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          onboardingBackground(),

          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                constraints: const BoxConstraints(
                  maxWidth: 500,
                ),
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.3),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.08),
                      blurRadius: 25,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      "Create Account",
                      style: AppTextStyles.displayMedium,
                    ),

                    spaceHeight(10),

                    Text(
                      "Get started with SmartAuto Post",
                      style: AppTextStyles.subtitle,
                    ),

                    spaceHeight(25),

                    _stepIndicator(),

                    spaceHeight(35),

                    SizedBox(
                      height: 310,
                      child: PageView(
                        controller: controller.pageController,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          _stepOne(),
                          _stepTwo(),
                        ],
                      ),
                    ),

                    spaceHeight(25),

                    _continueButton(),

                    spaceHeight(25),

                    InkWell(
                      onTap: ()=> controller.navigateTo(RouteNames.signInScreen),
                      child: RichText(
                        text: TextSpan(
                          style: AppTextStyles.body,
                          children: [
                            const TextSpan(
                              text: "Already have an account? ",
                            ),
                            TextSpan(
                              text: "Sign In",
                              style: AppTextStyles.link,
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepIndicator() {
    return Obx(
          () =>
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              spaceWidth(10),

              Expanded(
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: controller.currentStep.value == 1
                        ? AppColors.primary
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
    );
  }

  Widget _stepOne() {
    return Column(
      children: [
        customTextField(
          labelName: "Full Name",
          controller: controller.fullNameController,
          hintText: "John Doe",
          prefixIcon: Icons.person_outline,
        ),

        spaceHeight(20),

        customTextField(
          labelName: "Email",
          controller: controller.emailController,
          hintText: "your@email.com",
          prefixIcon: Icons.mail_outline,
        ),

        spaceHeight(20),

        Obx(
              () =>
              customTextField(
                labelName: "Password",
                controller: controller.passwordController,
                hintText: "Create a password",
                prefixIcon: Icons.lock_outline,
                obscureText: controller.obscurePassword.value,
                suffixIcon: IconButton(
                  onPressed: controller.togglePassword,
                  icon: Icon(
                    controller.obscurePassword.value
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                ),
              ),
        ),
      ],
    );
  }

  Widget _stepTwo() {
    return Column(
      children: [
        customTextField(
          labelName: "Company Name",
          controller: controller.companyController,
          hintText: "Your Company",
          prefixIcon: Icons.business_outlined,
        ),

        spaceHeight(20),

        customDropdown(
          label: "Industry",
          value: controller.selectedIndustry,
          items: industries,
        ),

        spaceHeight(20),

        customDropdown(
          label: "Timezone",
          value: controller.selectedTimezone,
          items: timezones,
        ),
      ],
    );
  }

  Widget _continueButton() {
    return Obx(
          () =>
          customButton(
            title: controller.currentStep.value == 0
                ? "Continue"
                : "Create Account",
            icon: Icons.arrow_forward_ios_rounded,
            onTap: controller.nextStep,
          ),
    );
  }
}