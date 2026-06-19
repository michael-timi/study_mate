import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:study_mate/controllers/auth_controller.dart';
import 'package:study_mate/utils/validator.dart';
import 'package:study_mate/views/widget/image_url.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthController());
    final formKey = GlobalKey<FormState>();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final isLogin = true.obs;
    return Scaffold(
      appBar: AppBar(
        title: Text(isLogin.value ? 'Sign In' : 'Sign Up'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: Obx(() {
            return Column(
              children: [
                ElevatedButton(
                  onPressed: () async {
                    await authController.signInWithGoogle();
                  },
                  child: SvgPicture.asset(ImageUrl.google,
                      height: Get.height * 0.025),
                ),
                Gap(Get.height * 0.02),
                Row(
                  children: [
                    const Expanded(
                      child: Divider(),
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: Get.height * 0.02),
                      child: Text(
                        'OR',
                      ),
                    ),
                    const Expanded(
                      child: Divider(),
                    ),
                  ],
                ),
                Gap(Get.height * 0.02),
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(labelText: 'Email'),
                  validator: Validators.validateEmail,
                ),
                Gap(Get.height * 0.02),
                TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  validator: Validators.validatePassword,
                ),
                Gap(Get.height * 0.02),
                if (!isLogin.value)
                  Column(
                    children: [
                      TextFormField(
                        decoration:
                            InputDecoration(labelText: 'Confirm Password'),
                        obscureText: true,
                        validator: (value) {
                          if (value != passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                      Gap(Get.height * 0.02),
                    ],
                  ),
                Gap(Get.height * 0.02),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 8,
                      padding:
                          EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: authController.isLoading.value
                        ? null
                        : () async {
                            if (formKey.currentState!.validate()) {
                              if (isLogin.value) {
                                await authController.signIn(
                                  emailController.text,
                                  passwordController.text,
                                );
                              } else {
                                await authController.signUp(
                                  emailController.text,
                                  passwordController.text,
                                );
                              }
                            }
                          },
                    child: authController.isLoading.value
                        ? CircularProgressIndicator()
                        : Text(isLogin.value ? 'Sign In' : 'Sign Up'),
                  ),
                ),
                Gap(Get.height * 0.02),
                TextButton(
                  onPressed: () {
                    isLogin.toggle();
                  },
                  child: Text(isLogin.value
                      ? 'Create an account'
                      : 'Already have an account? Sign In'),
                ),
                TextButton(
                  onPressed: () {
                    Get.dialog(
                      AlertDialog(
                        title: Text('Reset Password'),
                        content: TextFormField(
                          controller: emailController,
                          decoration: InputDecoration(labelText: 'Email'),
                          validator: Validators.validateEmail,
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                authController
                                    .resetPassword(emailController.text);
                                Get.back();
                              }
                            },
                            child: Text('Submit'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Text('Forgot Password?'),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
