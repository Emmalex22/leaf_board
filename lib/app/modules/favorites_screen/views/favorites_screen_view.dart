import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:leafboard/app/modules/movies_screen/controllers/movies_screen_controller.dart';

class FavoritesScreenView extends GetView<MoviesScreenController> {
  const FavoritesScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
        'Favorite Movies',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        final favs = controller.favorites;
        if(favs.isEmpty) {
          return Center(
            child: const Text(
              'No Favourite Videos added yet',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold,
              ),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
          itemCount: favs.length,
          itemBuilder: (context, index) {
            final movie = favs[index];
            return ListTile(
              leading: Image.asset(
                movie.imageAsset,
                width: 75,
                height: 50,
                fit: BoxFit.cover,
              ),
              title: Text(movie.title),
              trailing: IconButton(
                icon: Icon(Icons.remove_circle),
                onPressed: () => controller.toggleFavorite(movie),
            ));
          }
        );
      })
    );
  }
}
