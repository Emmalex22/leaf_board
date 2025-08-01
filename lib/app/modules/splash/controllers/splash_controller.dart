import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'package:leafboard/app/routes/app_pages.dart';

class SplashController extends GetxController with GetSingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;

  @override
  void onInit() {
    super.onInit();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    animation = CurvedAnimation(
      parent: animationController,
      curve: Curves.easeOut,
    );
    animation.addListener(() => update());
    animationController.forward();
    animationController.addStatusListener((status) {
      if(status == AnimationStatus.completed) {
        Timer(Duration(milliseconds: 400), () {
          Get.offAllNamed(Routes.welcomeScreen);
        });
      }
    });
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}