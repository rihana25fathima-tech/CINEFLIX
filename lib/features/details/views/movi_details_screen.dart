import 'package:cineflix/data/model/movie_model.dart';
import 'package:cineflix/features/details/viewmodels/movie_details_provider.dart';

import 'package:cineflix/features/details/widget/details_backdrop.dart';
import 'package:cineflix/features/details/widget/movi_overview.dart';
import 'package:cineflix/features/details/widget/movie_information.dart';
import 'package:cineflix/features/details/widget/movie_title_section.dart';
import 'package:cineflix/features/details/widget/mvie_sction_buttun.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MovieDetailsScreen extends ConsumerWidget {
  final MovieModel movie;

  const MovieDetailsScreen({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFF080808),
      body: CustomScrollView(
        slivers: [
          DetailsBackdrop(movie: movie),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MovieTitleSection(movie: movie),

                  const SizedBox(height: 20),

                  MovieActionButtons(
                    onSave: () async {
                      final success = await ref
                          .read(movieDetailsProvider.notifier)
                          .saveMovie(movie);

                      if (!context.mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            success
                                ? 'Movie saved to Downloads!'
                                : 'Unable to save movie.',
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  MovieOverview(overview: movie.overview),

                  const SizedBox(height: 25),

                  MovieInformation(movie: movie),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}