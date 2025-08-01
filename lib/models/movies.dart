class Movie {
  final int id;
  final String title;
  final String imageAsset;

  Movie({
    required this.id,
    required this.title,
    required this.imageAsset,
  });
   @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Movie &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}