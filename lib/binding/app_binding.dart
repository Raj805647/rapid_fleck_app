import 'package:base_module/base/base_binding.dart';
import 'package:rapid_fleck_app/features/auth/forgot_password/forgot_password_controller.dart';
import 'package:rapid_fleck_app/features/auth/forgot_password/forgot_password_screen.dart';
import 'package:rapid_fleck_app/features/auth/onboarding/onboarding_controller.dart';
import 'package:rapid_fleck_app/features/auth/sign_in/sign_in_controller.dart';
import '../features/auth/sign_up/sign_up_controller.dart';
import '../features/auth/splash/splash_controller.dart';
import '../features/screens/bottom_nav_bar/bottom_nav_bar_controller.dart';
import '../features/screens/home/home_controller.dart';
import '../features/screens/setting/setting_controller.dart';

class SplashBinding extends BaseBinding<SplashController> {
  @override
  SplashController createController() {
    return SplashController();
  }
}

class OnboardingBinding extends BaseBinding<OnboardingController> {
  @override
  OnboardingController createController() {
    return OnboardingController();
  }
}

class SignInBinding extends BaseBinding<SignInController> {
  @override
  SignInController createController() {
    return SignInController();
  }
}

class SignUpBinding extends BaseBinding<SignUpController> {
  @override
  SignUpController createController() {
    return SignUpController();
  }
}

class ForgotPasswordBinding extends BaseBinding<ForgotPasswordController> {
  @override
  ForgotPasswordController createController() {
    return ForgotPasswordController();
  }
}



class BottomNavigationBinding extends BaseBinding<BottomNavBarController> {
  @override
  BottomNavBarController createController() {
    return BottomNavBarController();
  }
}

class HomeBinding extends BaseBinding<HomeController> {
  @override
  HomeController createController() {
    return HomeController();
  }
}


class SettingScreenBinding extends BaseBinding<SettingController> {
  @override
  SettingController createController() {
    return SettingController();
  }
}



