import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';
import '../../home/views/home_view.dart';
import '../../movies_screen/views/movies_screen_view.dart';
import '../../favorites_screen/views/favorites_screen_view.dart';
import '../../profile/views/profile_view.dart';
import 'package:leafboard/app/modules/profile/controllers/profile_controller.dart';
import 'package:leafboard/app/modules/movies_screen/controllers/movies_screen_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});
  
  @override
  Widget build(BuildContext context) {
    Get.put(MoviesScreenController(), permanent: true);
    Get.put(ProfileController(), permanent: true);
    final pages = [
      const HomeView(),
      const MoviesScreenView(),
      const FavoritesScreenView(),
      const ProfileView(),
    ];
    return Scaffold(
      body: Obx(() =>
        IndexedStack(
          index: controller.currentIndex.value,
          children: pages,
        ),
      ),
      bottomNavigationBar: Obx(() =>
         BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          items: const[
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'Movies'),
            BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favourites'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
         ),
      ),
    );
  }
}
