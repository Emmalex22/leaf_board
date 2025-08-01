import 'package:get/get.dart';
import 'package:leafboard/app/routes/app_pages.dart';

class ProfileController extends GetxController {
  final name = ''.obs;
  final email = ''.obs;
  final avatar = ''.obs;
  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map <String, String>?;
    if (args != null) {
      name.value = args['name'] ?? '';
      email.value = args['email'] ?? '';
      avatar.value = args['avatar'] ?? '';
    }
  }
  void logout() {
    Get.offAllNamed(Routes.login);
  }
  void editProfile(){
    //placeholder
  }
  void viewNotification(){
    //placeholder
  }
  void selectImage(){
    //placeholder
  }
}
