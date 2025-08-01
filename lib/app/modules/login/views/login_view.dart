import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/login_controller.dart';
import 'package:leafboard/app/widgets/custom_input_field.dart';
import 'package:leafboard/app/routes/app_pages.dart';

class LoginView extends GetView<LoginController>{
  const LoginView({super.key});
  
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: [
              const Text(
                'Welcome Back',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: size.height * 0.02),
              Text(
                'Login to your Account',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 24),
              InputField(
                label: 'Email',
                hintText: 'Enter Email',
                isPassword: false,
                prefixIcon: Icons.email,
                controller: controller.emailController,
                isPasswordHidden: controller.isPasswordHidden,
                togglePasswordIcon: controller.togglePasswordIcon,
              ),
              const SizedBox(height: 16),
              InputField(
                label: 'Password',
                hintText: 'Enter your password',
                isPassword: true,
                prefixIcon: Icons.lock,
                controller: controller.passwordController,
                isPasswordHidden: controller.isPasswordHidden,
                togglePasswordIcon: controller.togglePasswordIcon,
              ),
              SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: controller.loginUser,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                  child: Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an accountt yet? ",
                    style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.w500),
                  ),
                  GestureDetector(
                    onTap: () 
                    {
                      Get.toNamed(Routes.signup);
                    },
                    child: Text(
                      'Signup',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}