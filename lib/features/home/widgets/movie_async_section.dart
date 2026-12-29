import 'package:cineflix/data/model/movie_model.dart';
import 'package:cineflix/features/home/widgets/featured_movie_banner.dart';
import 'package:cineflix/features/home/widgets/movie_section.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MovieAsyncSection extends StatelessWidget {
  final AsyncValue<List<MovieModel>> movies;
  final String title;
  final bool showBanner;

  const MovieAsyncSection({
    super.key,
    required this.movies,
    required this.title,
    this.showBanner = false,
  });

  @override
  Widget build(BuildContext context) {
    return movies.when(
      loading: () => Center(child: CircularProgressIndicator()),

      error: (error, stackTrace) => Center(
        child: Text(error.toString(), style: TextStyle(color: Colors.white)),
      ),

      data: (movies) => movies.isEmpty
          ? SizedBox()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showBanner) FeaturedMovieBanner(movies: movies),
                if (showBanner) SizedBox(height: 25),
                MovieSection(title: title, movies: movies),
              ],
            ),
    );
  }
}
