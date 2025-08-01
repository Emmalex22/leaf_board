import 'package:get/get.dart';

import 'package:leafboard/app/modules/movies_screen/controllers/movies_screen_controller.dart';

class FavoritesScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MoviesScreenController(), fenix: true);
  }
}