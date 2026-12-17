
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cineflix/core/constants/api_constants.dart';
import 'package:cineflix/core/theme/app_color.dart';
import 'package:cineflix/data/model/movie_model.dart';
import 'package:cineflix/features/details/views/movi_details_screen.dart';
import 'package:flutter/material.dart';

class MovieCard extends StatelessWidget {
  final MovieModel movie;

  const MovieCard({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {

    final imageUrl = movie.posterPath != null
        ? '${ApiConstants.imageUrl}${movie.posterPath}'
        : null;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                MovieDetailsScreen(movie: movie),
          ),
        );
      },

      child: SizedBox(
        width: 125,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // Movie Poster
            ClipRRect(
              borderRadius: BorderRadius.circular(7),

              child: SizedBox(
                height: 165,
                width: 125,

                child: Stack(
                  fit: StackFit.expand,

                  children: [

                    // Poster Image
                    if (imageUrl != null)
                      CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,

                        placeholder: (context, url) =>
                            Container(
                          color: AppColors.cardColor,
                          child: const Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          ),
                        ),

                        errorWidget: (context, url, error) =>
                            Container(
                          color: AppColors.cardColor,
                          child: const Icon(
                            Icons.movie,
                            color: Colors.white54,
                            size: 35,
                          ),
                        ),
                      )
                    else
                      Container(
                        color: AppColors.cardColor,
                        child: const Icon(
                          Icons.movie,
                          color: Colors.white54,
                          size: 35,
                        ),
                      ),

                    // Rating Badge
                    Positioned(
                      bottom: 7,
                      left: 7,

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 4,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(4),
                        ),

                        child: Row(
                          children: [

                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 13,
                            ),

                            const SizedBox(width: 3),

                            Text(
                              movie.voteAverage.toStringAsFixed(1),

                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Movie Title
            Text(
              movie.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}