import 'package:cinetrack/data/dummy_movies.dart';
import 'package:cinetrack/models/movie.dart';
import 'package:cinetrack/widgets/movie_card.dart';
import 'package:cinetrack/widgets/stat_card.dart';
import 'package:flutter/material.dart';
import 'package:cinetrack/widgets/home_header.dart';
void main() {
  runApp(const CineTrackApp());
}

class CineTrackApp extends StatelessWidget {
  const CineTrackApp({super.key});
  @override
  Widget build(BuildContext context) {
    final movie = dummyMovies[0];

    return MaterialApp(
      title: 'CineTrack',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(body: Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            HomeHeader(),
            SizedBox(height: 20),
            Text('Welcome to CineTrack!'),
             StatCard(icon: Icons.movie, value: '15', title: 'Watched Movies',),
             MovieCard(movie: movie),
          ],
         

        ),
      
        )),
    );
  }
}

       
 