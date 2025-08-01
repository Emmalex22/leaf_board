import 'package:get/get.dart';
import 'package:leafboard/models/movies.dart';

class MoviesScreenController extends GetxController {
  final movies = <Movie>[].obs;
  final favorites = <Movie>[].obs;
  @override
  void onInit() {
    super.onInit();
    movies.assignAll([
      Movie(id: 1, title: 'Fantastic four', imageAsset: 'assets/images/fantastic_four.jpg'),
      Movie(id: 2, title: 'Superman', imageAsset: 'assets/images/superman.jpg'),
      Movie(id: 3, title: 'Smurfs', imageAsset: 'assets/images/smurfs.jpg'),
      Movie(id: 4, title: 'F1 - The Movie', imageAsset: 'assets/images/f1-movie.jpg'),
      Movie(id: 5, title: 'Jurassic World - The Rebirth', imageAsset: 'assets/images/jurrasic_worldRebirth.jpg'),
    ]);
  }
  void toggleFavorite(Movie movie) {
    favorites.contains(movie) ? favorites.remove(movie) : favorites.add(movie);
  }
  bool isFavorites(Movie movie) => favorites.contains(movie);
}
