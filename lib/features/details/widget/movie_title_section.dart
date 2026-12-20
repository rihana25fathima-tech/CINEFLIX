import 'package:cineflix/data/model/movie_model.dart';
import 'package:flutter/material.dart';

class MovieTitleSection extends StatelessWidget {
  final MovieModel movie;

  const MovieTitleSection({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          movie.title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Icon(Icons.star, color: Colors.amber, size: 20),
            SizedBox(width: 5),
            Text(
              movie.voteAverage.toStringAsFixed(1),
              style: TextStyle(color: Colors.white),
            ),
            SizedBox(width: 15),
            Text(
              movie.releaseDate.isNotEmpty
                  ? movie.releaseDate.substring(0, 4)
                  : 'Release date unavailable',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ],
    );
  }
}
