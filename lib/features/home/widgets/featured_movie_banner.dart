import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cineflix/core/constants/api_constants.dart';
import 'package:cineflix/data/model/movie_model.dart';
import 'package:cineflix/features/details/views/movi_details_screen.dart';
import 'package:flutter/material.dart';

class FeaturedMovieBanner extends StatefulWidget {
  final List<MovieModel> movies;

  const FeaturedMovieBanner({super.key, required this.movies});

  @override
  State<FeaturedMovieBanner> createState() => _FeaturedMovieBannerState();
}

class _FeaturedMovieBannerState extends State<FeaturedMovieBanner> {
  late PageController pageController;
  Timer? timer;

  int currentIndex = 0;

  @override
  void initState() {
    super.initState();

    pageController = PageController();

    timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (widget.movies.isEmpty || widget.movies.length < 2) {
        return;
      }

      currentIndex++;

      if (currentIndex >= widget.movies.length) {
        currentIndex = 0;
      }

      pageController.animateToPage(
        currentIndex,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.movies.isEmpty) {
      return const SizedBox();
    }

    return SizedBox(
      height: 500,
      width: double.infinity,
      child: PageView.builder(
        controller: pageController,
        itemCount: widget.movies.length,
        onPageChanged: (index) {
          currentIndex = index;
        },
        itemBuilder: (context, index) {
          final movie = widget.movies[index];
          final imageUrl = movie.backdropPath != null
              ? 'https://image.tmdb.org/t/p/w1280${movie.backdropPath}'
              : null;
          return Stack(
            fit: StackFit.expand,
            children: [
              if (imageUrl != null)
                CachedNetworkImage(imageUrl: imageUrl, fit: BoxFit.cover)
              else
                Container(color: Colors.grey.shade900),
              // Left gradient
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      const Color.fromARGB(
                        255,
                        110,
                        107,
                        107,
                      ).withValues(alpha: 0.7),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),

              // Bottom gradient
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.95),
                    ],
                  ),
                ),
              ),

              Positioned(
                left: 20,
                right: 20,
                bottom: 25,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.w900,
                        height: 1.1,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                        const SizedBox(width: 6),
                        Text(
                          movie.voteAverage.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Text(
                          movie.releaseDate.isNotEmpty
                              ? movie.releaseDate.substring(0, 4)
                              : 'N/A',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Text(
                      movie.overview,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 18),

                    Row(
                      children: [
                        // Play Button
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.play_arrow, size: 25),
                          label: const Text(
                            'Play',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // More Info Button
                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => 
                            MovieDetailsScreen(movie: movie),
                            ));
                          },
                          icon: const Icon(Icons.info_outline, size: 22),
                          label: const Text(
                            'More Info',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.shade700.withValues(
                              alpha: 0.8,
                            ),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
