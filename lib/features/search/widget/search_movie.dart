import 'package:cached_network_image/cached_network_image.dart';
import 'package:cineflix/core/constants/image_constants.dart';
import 'package:cineflix/data/model/movie_model.dart';
import 'package:flutter/material.dart';

class SearchMovieCard extends StatelessWidget {
  final MovieModel movie;
  final VoidCallback onTap;

  const SearchMovieCard({
    super.key,
    required this.movie,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: movie.posterPath != null
                  ? CachedNetworkImage(
                      imageUrl:
                          '${ImageConstants.imageUrl}${movie.posterPath}',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      color: Colors.grey.shade900,
                      child: const Center(
                        child: Icon(
                          Icons.movie,
                          color: Colors.white,
                        ),
                      ),
                    ),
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
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}