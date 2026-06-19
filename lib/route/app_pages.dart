import 'package:get/get.dart';
import 'package:study_mate/views/auth/auth_screen.dart';
import 'package:study_mate/views/auth/dashboard_screen.dart';
import 'package:study_mate/views/auth/onboarding_screen.dart';
import 'package:study_mate/views/auth/profile_screen.dart';
import 'package:study_mate/views/auth/register_screen.dart';
import 'package:study_mate/views/auth/reset_password_screen.dart';
import 'package:study_mate/views/auth/splash_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.SPlASH, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.ONBOARDING, page: () => const OnboardingScreen()),
    GetPage(name: AppRoutes.AUTH, page: () => const AuthScreen()),
    GetPage(name: AppRoutes.RESET, page: () => const ResetPasswordScreen()),
    GetPage(name: AppRoutes.SIGNUP, page: () => const RegisterScreen()),
    GetPage(name: AppRoutes.DASHBOARD, page: () => const DashboardScreen()),
    GetPage(name: AppRoutes.PROFILE, page: () => const ProfileScreen()),
  ];
}
