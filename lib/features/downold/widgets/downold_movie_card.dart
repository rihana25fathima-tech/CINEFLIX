import 'package:cached_network_image/cached_network_image.dart';
import 'package:cineflix/core/constants/api_constants.dart';
import 'package:cineflix/data/model/movie_model.dart';
import 'package:flutter/material.dart';

class DownloadMovieCard extends StatelessWidget {
  final MovieModel movie;

  const DownloadMovieCard({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: movie.posterPath != null
                ? CachedNetworkImage(
                    imageUrl:
                        '${ApiConstants.imageUrl}${movie.posterPath}',
                    width: double.infinity,
                    fit: BoxFit.cover,
                  )
                : const Icon(Icons.movie, color: Colors.white),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          movie.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          '⭐ ${movie.voteAverage.toStringAsFixed(1)}',
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}