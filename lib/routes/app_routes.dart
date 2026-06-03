import 'package:rapid_fleck_app/features/auth/onboarding/onboarding_screen.dart';
import 'package:rapid_fleck_app/features/auth/sign_up/sign_up_screen.dart';
import 'package:rapid_fleck_app/features/screens/bottom_nav_bar/bottom_nav_bar_screen.dart';
import 'package:rapid_fleck_app/routes/route_names.dart';

import '../binding/app_binding.dart';
import '../features/auth/forgot_password/forgot_password_screen.dart';
import '../features/auth/sign_in/sign_in_screen.dart';
import '../features/auth/splash/splash_screen.dart';
import 'package:get/get.dart';

import '../features/screens/home/home_screen.dart';
import '../features/screens/setting/setting_screen.dart';

class AppRoutes {
  static List<GetPage> appRoutes = [
    //auth routes
    GetPage(
      name: RouteNames.splashScreen,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: RouteNames.onBoardingScreen,
      page: () => OnboardingScreen(),
      binding: OnboardingBinding(),
    ),

    GetPage(
      name: RouteNames.signInScreen,
      page: () => SignInScreen(),
      binding: SignInBinding(),
    ),

    GetPage(
      name: RouteNames.signUpScreen,
      page: () => SignUpScreen(),
      binding: SignUpBinding(),
    ),

    GetPage(
      name: RouteNames.forgotPasswordScreen,
      page: () => ForgotPasswordScreen(),
      binding: ForgotPasswordBinding(),
    ),

    //others routes
    GetPage(
      name: RouteNames.bottomNavigationScreen,
      page: () => BottomNavBarScreen(),
      binding: BottomNavigationBinding(),
    ),

     GetPage(
      name: RouteNames.homeScreen,
      page: () => HomeScreen(),
      binding: HomeBinding(),
    ),


     GetPage(
      name: RouteNames.settingScreen,
      page: () => SettingScreen(),
      binding: SettingScreenBinding(),
    ),


  ];
}
