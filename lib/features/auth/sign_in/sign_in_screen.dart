import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rapid_fleck_app/features/auth/sign_in/sign_in_controller.dart';
import 'package:rapid_fleck_app/routes/route_names.dart';
import 'package:rapid_fleck_app/widget/ui_design.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_style.dart';
import '../../../widget/custom_button.dart';
import '../../../widget/custom_textfield.dart';
import '../../../widget/help_widget.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  final controller = Get.put(SignInController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          onboardingBackground(),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Center(
              child: SingleChildScrollView(
                child: Container(
                  width: 500,
                  padding: EdgeInsets.symmetric(vertical: 30),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.3),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(
                      color: Colors.white.withOpacity(.4),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.08),
                        blurRadius: 30,
                        spreadRadius: 2,
                        offset: const Offset(0, 15),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      headerContent(),

                      spaceHeight(20),

                      textField(),
                      spaceHeight(15),

                      _biometricRow(),

                      spaceHeight(20),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: customButton(
                          title: 'Sign In',
                          onTap: ()=> controller.navigateTo(RouteNames.bottomNavigationScreen),
                          isLoading: false,
                        ),
                      ),

                      spaceHeight(20),

                      divider(),

                      spaceHeight(20),

                      _socialButtons(),

                      spaceHeight(20),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: InkWell(
                          onTap: ()=> controller.navigateTo(RouteNames.signUpScreen),
                          child: RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                color: Colors.black54,
                                fontSize: 18,
                              ),
                              children: [
                                const TextSpan(text: "Don't have an account? "),
                                TextSpan(
                                  text: "Create Account",
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget headerContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Text(
            "Welcome Back 👋",
            style: AppTextStyles.displayMedium,
          ),
          spaceHeight(8),
          Text(
            "Sign in to continue managing your content with SmartAuto Post",
            style: AppTextStyles.subtitle,
          ),
        ],
      ),
    );
  }
  Widget textField() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Column(
      children: [
        customTextField(
          labelName: 'Email',
          controller: controller.emailController,
          hintText: "your@email.com",
          prefixIcon: Icons.mail_outline,
          keyboardType: TextInputType.emailAddress,
        ),
        spaceHeight(15),

        Obx(
              () => customTextField(
            labelName: 'Password',
            controller: controller.passwordController,
            hintText: "Enter your password",
            prefixIcon: Icons.lock_outline,
            obscureText: controller.obscureText.value,
            suffixIcon: IconButton(
              onPressed: controller.togglePassword,
              icon: Icon(
                controller.obscureText.value
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: Colors.grey.shade500,
              ),
            ),
          ),
        ),
      ],
    ),
  );}
    Widget _biometricRow() {
    return Row(
      children: [
        Obx(
              () => Switch.adaptive(
            value: controller.biometricEnabled.value,
            onChanged: controller.toggleBiometric,
          ),
        ),

        const Icon(
          Icons.fingerprint,
          size: 22,
        ),

        spaceWidth(8),

        Text(
          "Biometric Login",
          style: AppTextStyles.body,
        ),

        const Spacer(),

        TextButton(
          onPressed: () => controller.navigateTo(RouteNames.forgotPasswordScreen),
          child: Text(
            "Forgot Password?",
            style: AppTextStyles.link,
          ),
        )
      ],
    );
  }

  Widget divider() {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: Colors.grey.shade300,
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
          ),
          child: Text(
            "OR CONTINUE WITH",
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
        ),

        Expanded(
          child: Divider(
            color: Colors.grey.shade300,
          ),
        ),
      ],
    );
  }
  Widget _socialButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          socialButton(
            title: "Google",
            icon: Icons.g_mobiledata,
          ),

          spaceWidth(8),

          socialButton(
            title: "LinkedIn",
            icon: Icons.business_center_outlined,
          ),

          spaceWidth(8),

          socialButton(
            title: "Facebook",
            icon: Icons.facebook,
          ),
        ],
      ),
    );
  }
}
