import 'package:cinetrack/data/dummy_movies.dart';
import 'package:cinetrack/models/movie.dart';
import 'package:cinetrack/utils/movie_helpers.dart';
import 'package:cinetrack/widgets/home_header.dart';
import 'package:cinetrack/widgets/movie_card.dart';
import 'package:cinetrack/widgets/section_title.dart';
import 'package:cinetrack/widgets/stat_card.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<int> watchedMovies = [];
  var currentFilter = MovieFilter.all;

  @override
  void initState() {
    super.initState();
    watchedMovies = [dummyMovies[0].id, dummyMovies[1].id];
  }

  @override
  Widget build(BuildContext context) {
    final totalMovies = dummyMovies.length;
    final average = averageRating(dummyMovies);
    final filteredMovies = dummyMovies.where((movie) {
      switch (currentFilter) {
        case MovieFilter.watched:
          return watchedMovies.contains(movie.id);
        case MovieFilter.unwatched:
          return !watchedMovies.contains(movie.id);
        case MovieFilter.all:
        default:
          return true;
      }
    }).toList();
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionTitle(
                      title: 'All Movies',
                      trailing:
                          'Showing ${filteredMovies.length} of $totalMovies',
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        FilterChip(
                          label: const Text('All'),
                          selected: currentFilter == MovieFilter.all,
                          onSelected: (selected) {
                            setState(() {
                              currentFilter = MovieFilter.all;
                            });
                          },
                        ),
                        FilterChip(
                          label: const Text('Watched'),
                          selected: currentFilter == MovieFilter.watched,
                          onSelected: (selected) {
                            setState(() {
                              currentFilter = MovieFilter.watched;
                            });
                          },
                        ),
                        FilterChip(
                          label: const Text('Unwatched'),
                          selected: currentFilter == MovieFilter.unwatched,
                          onSelected: (selected) {
                            setState(() {
                              currentFilter = MovieFilter.unwatched;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              ..._buildGenreSections(filteredMovies),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildGenreSections(List<Movie> movies) {
    final sections = <Widget>[];

    for (final genre in Genre.values) {
      final moviesOfGenre = moviesByGenre(movies, genre);

      if (moviesOfGenre.isEmpty) {
        continue;
      }

      sections.add(
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionTitle(
                title: genreLabel(genre),
                trailing: '${moviesOfGenre.length} movies',
              ),
              const SizedBox(height: 8),
              ...moviesOfGenre.map(
                (movie) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: MovieCard(
                    movie: movie,
                    watched: watchedMovies.contains(movie.id) ? true : false,
                    onToggleWatched: () {
                      setState(() {
                        if (watchedMovies.contains(movie.id)) {
                          watchedMovies.remove(movie.id);
                        } else {
                          watchedMovies.add(movie.id);
                        }
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      );
    }

    return sections;
  }
}
