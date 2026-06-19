import 'package:get/get.dart';
import 'package:study_mate/services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();
  var isLoading = false.obs;

  // Sign up with email and password
  Future<void> signUp(String email, String password) async {
    try {
      isLoading(true);
      await _authService.signUp(email, password);
      Get.snackbar('Success', 'Account created successfully');
      Get.offAllNamed('/home'); // Navigate to home page after sign-up
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }

  // Sign in with email and password
  Future<void> signIn(String email, String password) async {
    try {
      isLoading(true);
      await _authService.signIn(email, password);
      Get.snackbar('Success', 'Signed in successfully');
      Get.offAllNamed('/home'); // Navigate to home page after sign-in
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }

  // Sign in with Google
  Future<void> signInWithGoogle() async {
    try {
      isLoading(true);
      await _authService.signInWithGoogle();
      Get.snackbar('Success', 'Signed in with Google successfully');
      Get.offAllNamed('/home'); // Navigate to home page after sign-in
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _authService.signOut();
      Get.snackbar('Success', 'Signed out successfully');
      Get.offAllNamed('/auth'); // Navigate to auth page after sign-out
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    try {
      isLoading(true);
      await _authService.resetPassword(email);
      Get.snackbar('Success', 'Password reset email sent');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }

  // Check if user is logged in
  bool isLoggedIn() {
    return _authService.isLoggedIn();
  }
}
