import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:leafboard/app/widgets/custom_input_field.dart';
import '../controllers/signup_controller.dart';
import 'package:leafboard/app/routes/app_pages.dart';

class SignupView extends GetView<SignupController> {
  const SignupView ({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Create an Account',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: size.height *0.04),
              InputField(
                label: 'Full Name',
                hintText: 'Enter First naame and Last name',
                controller: controller.nameController,
                prefixIcon: Icons.person,
                isPassword: false,
                isPasswordHidden: controller.isPasswordHidden,
                togglePasswordIcon: controller.togglePasswordIcon,
              ),
              SizedBox(height: 16),
              InputField(
                label: 'Email',
                hintText: 'Enter valid Email address',
                controller: controller.emailController,
                prefixIcon: Icons.email,
                isPassword: false,
                isPasswordHidden: controller.isPasswordHidden,
                togglePasswordIcon: controller.togglePasswordIcon,
              ),
              const SizedBox(height: 16),
              InputField(
                label: 'Password',
                hintText: 'Enter an 8 character password',
                controller: controller.passwordController,
                isPassword: true,
                isPasswordHidden: controller.isPasswordHidden,
                togglePasswordIcon: controller.togglePasswordIcon,
              ),
              SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: controller.signupUser,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                  ),
                  child: const Text('SignUp', style: TextStyle(fontSize: 20, color: Colors.white)),
                ),
              ),
              SizedBox(height: 32),
              GestureDetector(
                onTap: () {},
                child: Container(
                  alignment: Alignment.center,
                  height: 48,
                  width: double.infinity,
                  decoration: BoxDecoration(border: Border.all(color: Colors.grey, width: 1.0), borderRadius: BorderRadius.circular(32)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/google.png', width: 24, height: 24),
                      const SizedBox(width: 10),
                      const Text(
                        'Continue with Google',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  )],
                  ),
                ),
              ),
              SizedBox(height: 16),
              GestureDetector(
                onTap: () {},
                child: Container(
                  alignment: Alignment.center,
                  height: 48,
                  width: double.infinity,
                  decoration: BoxDecoration(border: Border.all(color: Colors.grey, width: 1.0), borderRadius: BorderRadius.circular(32)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/Apple.png'),
                      SizedBox(width: 10),
                      const Text(
                        'Continue with Apple',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  GestureDetector(
                    onTap: () => Get.toNamed(Routes.login),
                    child: const Text(
                      'Login',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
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