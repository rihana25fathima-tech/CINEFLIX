import 'package:cineflix/data/model/movie_model.dart';
import 'package:cineflix/features/details/widget/info_row.dart';
import 'package:flutter/material.dart';

class MovieInformation extends StatelessWidget {
  final MovieModel movie;

  const MovieInformation({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text(
          'Movie Information',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
         SizedBox(height: 15),

        MovieInfoRow(
          title: 'Release Date',
          value: movie.releaseDate,
        ),

        MovieInfoRow(
          title: 'Rating',
          value: movie.voteAverage.toStringAsFixed(1),
        ),

        MovieInfoRow(
          title: 'Movie ID',
          value: movie.id.toString(),
        ),
      ],
    );
  }
}