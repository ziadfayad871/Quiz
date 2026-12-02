import 'package:cinetrack/models/movie.dart';

String genreLabel(Genre genre) {
  switch (genre) {
    case Genre.action:
      return 'Action';
    case Genre.comedy:
      return 'Comedy';
    case Genre.drama:
      return 'Drama';
    case Genre.sciFi:
      return 'Sci-Fi';
    case Genre.animation:
      return 'Animation';
  }
}

List<Movie> moviesByGenre(List<Movie> movies, Genre genre) {
  return movies.where((movie) => movie.genre == genre).toList();
}

enum MovieFilter { all, watched, unwatched }

Map<Genre, int> countByGenre(List<Movie> movies) {
  final counts = <Genre, int>{};
  for (final genre in Genre.values) {
    counts[genre] = 0;
  }

  for (final movie in movies) {
    counts[movie.genre] = (counts[movie.genre] ?? 0) + 1;
  }

  return counts;
}

double averageRating(List<Movie> movies) {
  if (movies.isEmpty) {
    return 0;
  }

  var total = 0.0;
  for (final movie in movies) {
    total += movie.rating;
  }

  return total / movies.length;
}
