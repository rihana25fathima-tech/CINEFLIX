import 'package:cached_network_image/cached_network_image.dart';
import 'package:cineflix/core/constants/api_constants.dart';
import 'package:cineflix/core/theme/app_color.dart';
import 'package:cineflix/data/model/movie_model.dart';
import 'package:flutter/material.dart';

class DetailsBackdrop extends StatelessWidget {
  final MovieModel movie;

  const DetailsBackdrop({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    final imagePath = movie.backdropPath ?? movie.posterPath;

    return SliverAppBar(
      expandedHeight: 350,
      pinned: true,
      backgroundColor: const Color(0xFF080808),
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back, color: Colors.white),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            if (imagePath != null)
              CachedNetworkImage(
                imageUrl:
                    'https://image.tmdb.org/t/p/w1280$imagePath',
                fit: BoxFit.cover,
                errorWidget: (context, url, error) =>
                    Container(color: AppColors.cardColor),
              )
            else
              Container(color: AppColors.cardColor),

            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Color(0xFF080808),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}