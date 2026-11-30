enum Genre { action, comedy, drama, sciFi, animation }

class Movie {
  final int id;
  final String title;
  final int year;
  final Genre genre;
  final double rating;
  final String description;

  const Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.genre,
    required this.rating,
    required this.description,
  });
}
