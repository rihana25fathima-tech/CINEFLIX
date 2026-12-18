import 'package:cached_network_image/cached_network_image.dart';
import 'package:cineflix/core/constants/image_constants.dart';
import 'package:cineflix/data/model/movie_model.dart';
import 'package:flutter/material.dart';

class DownloadMovieCard extends StatelessWidget {
  final MovieModel movie;
  final VoidCallback onDelete;

  const DownloadMovieCard({
    super.key,
    required this.movie,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1C),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              bottomLeft: Radius.circular(12),
            ),
            child: SizedBox(
              width: 110,
              height: 160,
              child: movie.posterPath != null
                  ? CachedNetworkImage(
                      imageUrl:
                          '${ImageConstants.imageUrl}${movie.posterPath}',
                      fit: BoxFit.cover,
                    )
                  : const Icon(Icons.movie, color: Colors.white),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    movie.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '⭐ ${movie.voteAverage.toStringAsFixed(1)}',
                    style: const TextStyle(color: Colors.grey),
                  ),
                  Text(
                    movie.releaseDate,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),

          IconButton(
            onPressed: onDelete,
            icon: const Icon(
              Icons.delete_outline,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}