import 'package:get/get.dart';
import 'package:flutter/material.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  // handle password hidden logic
  var isPasswordHidden = true.obs;
  void togglePasswordIcon() {
    isPasswordHidden.value = !isPasswordHidden.value;
    update();
  }
  void loginUser() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    //check if any of the fields is empty
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "All fields are required");
      return;
    }
    //login to the homescreen
    Get.offAllNamed('/dashboard', arguments: {"email": email});
  }
  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}