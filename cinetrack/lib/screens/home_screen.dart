import 'package:cinetrack/data/dummy_movies.dart';
import 'package:cinetrack/models/movie.dart';
import 'package:cinetrack/utils/movie_helpers.dart';
import 'package:cinetrack/widgets/home_header.dart';
import 'package:cinetrack/widgets/movie_card.dart';
import 'package:cinetrack/widgets/section_title.dart';
import 'package:cinetrack/widgets/stat_card.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final totalMovies = dummyMovies.length;
    final average = averageRating(dummyMovies);
    final genres = Genre.values;
    for (final genre in genres) {
      final moviesOfGenre = moviesByGenre(dummyMovies, genre);
      if (moviesOfGenre.isNotEmpty) {
        final movieCardSection;
        (genre, moviesOfGenre);
      }
    }
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeader(),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        icon: Icons.movie_outlined,
                        value: '$totalMovies',
                        title: 'Total',
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: StatCard(
                        icon: Icons.visibility_outlined,
                        value: '0',
                        title: 'Watched',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatCard(
                        icon: Icons.star_outline,
                        value: average.toStringAsFixed(1),
                        title: 'Avg Rating',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SectionTitle(
                  title: 'All Movies',
                  trailing: '$totalMovies movies',
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    for (final movie in dummyMovies)
                      MovieCard(
                        movie: movie,
                        onTap: () {
                          // Handle movie card tap
                        },
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
