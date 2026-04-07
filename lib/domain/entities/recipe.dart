class Recipe {
  final int id;
  final String title;
  final String image;
  final double? rating;
  final String? author;

  Recipe({required this.id, required this.title, required this.image, this.rating, this.author});
}