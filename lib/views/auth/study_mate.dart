import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_mate/controllers/auth_controller.dart';
import 'package:study_mate/route/app_pages.dart';
import 'package:study_mate/route/app_routes.dart';
import 'package:study_mate/services/api_service.dart';
import 'package:study_mate/theme/app_theme.dart';

class StudyMate extends StatelessWidget {
  const StudyMate({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ApiService());
    final authController = Get.put(AuthController());
    return GetMaterialApp(
      title: 'Study Mate',
      theme: AppTheme.lightTheme,
      initialRoute:
          authController.isLoggedIn() ? AppRoutes.DASHBOARD : AppRoutes.AUTH,
      getPages: AppPages.pages,
    );
  }
}
