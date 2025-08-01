import 'package:get/get.dart';

import '../controllers/movies_screen_controller.dart';

class MoviesScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MoviesScreenController>(
      () => MoviesScreenController(),
      fenix: true,
    );
  }
}