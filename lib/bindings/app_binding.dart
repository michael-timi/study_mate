import 'package:get/get.dart';
import 'package:study_mate/controllers/auth_controller.dart';
import 'package:study_mate/controllers/splash_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashScreenController(), permanent: true);
    Get.put(AuthController(), permanent: true);
  }
}
