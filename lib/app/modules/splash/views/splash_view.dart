import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});
  @override
  Widget build (BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: Center(
        child: GetBuilder<SplashController>(
          builder: (controller) {
            final value = controller.animation.value;
            return Transform.scale(
              scale: value,
              child: Image.asset(
                'assets/images/logo.jpg',
                width: size.width * 0.5,
              ),
            );
          },
        ),
      ),
    );
  }
}