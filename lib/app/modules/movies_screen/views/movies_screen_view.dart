import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/movies_screen_controller.dart';

class MoviesScreenView extends GetView<MoviesScreenController> {
  const MoviesScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Movies',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        final controller = Get.find<MoviesScreenController>();
        return ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
          itemCount: controller.movies.length,
          separatorBuilder: (_, _) => const Divider(),
          itemBuilder: (context, index) {
            final movie = controller.movies[index];
            final isFav = controller.isFavorites(movie);
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              leading: Image.asset(
                movie.imageAsset,
                width: 50,
                height: 75,
                fit: BoxFit.cover,
              ),
              title: Text(
                movie.title,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              trailing: IconButton(
                icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
                color: isFav ? Colors.red : null,
                onPressed: () => controller.toggleFavorite(movie),
              ),
            );
          }
        );
      }),
    );
  }
}