import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_text_style.dart';
import '../../../widget/custom_button.dart';
import '../../../widget/custom_textfield.dart';
import '../../../widget/help_widget.dart';
import '../../../widget/ui_design.dart';
import 'forgot_password_controller.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final controller = Get.put(ForgotPasswordController());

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
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.3),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: Colors.white.withOpacity(.4),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.08),
                      blurRadius: 25,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF2563EB),
                              Color(0xFF7C3AED),
                            ],
                          ),
                        ),
                        child: const Icon(
                          Icons.lock_reset_rounded,
                          color: Colors.white,
                          size: 42,
                        ),
                      ),
                    ),

                    spaceHeight(30),

                    Text(
                      "Forgot Password?",
                      style: AppTextStyles.displayMedium,
                    ),

                    spaceHeight(10),

                    Text(
                      "Enter your email address and we'll send you a link to reset your password.",
                      style: AppTextStyles.subtitle,
                    ),

                    spaceHeight(35),

                    customTextField(
                      labelName: "Email Address",
                      controller: controller.emailController,
                      hintText: "your@email.com",
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    spaceHeight(35),

                    customButton(
                      title: "Send Reset Link",
                      icon: Icons.send_rounded,
                      onTap: controller.sendResetLink,
                    ),

                    spaceHeight(25),

                    Center(
                      child: TextButton.icon(
                        onPressed: () {
                          Get.back();
                        },
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 25,
                          color: Colors.white,
                        ),
                        label: Text(
                          "Back to Login",
                          style: AppTextStyles.link,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}