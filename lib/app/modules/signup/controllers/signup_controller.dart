import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:leafboard/app/routes/app_pages.dart';


class SignupController extends GetxController {

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  var isPasswordHidden = true.obs;

  void togglePasswordIcon() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }
  
  void signupUser() {
    final fullName = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if(fullName.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", 'All fields are required');
      return;
    }
    // if successfull, navigate to the login screen
    Get.offAllNamed(Routes.login);
  }
  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}