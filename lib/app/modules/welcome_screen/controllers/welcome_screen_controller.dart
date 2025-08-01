import 'package:get/get.dart';
import 'package:leafboard/app/routes/app_pages.dart';

class WelcomeScreenController extends GetxController {
  void navigateToSignup() {
    Get.offAllNamed(Routes.signup);
  }
}
