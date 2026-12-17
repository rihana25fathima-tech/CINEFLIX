// 

import 'package:cineflix/features/home/viewmodels/movie_provider.dart';
import 'package:cineflix/features/home/widgets/featured_movie_banner.dart';
import 'package:cineflix/features/home/widgets/home_headers.dart';
import 'package:cineflix/features/home/widgets/movie_section.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  final VoidCallback onSearchTap;

  const HomeScreen({
    super.key,
    required this.onSearchTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final trending = ref.watch(trendingMovieProvider);
    final popular = ref.watch(popularMovieProvider);
    final topRated = ref.watch(topRatedMovieProvider);
    final upcoming = ref.watch(upcomingMovieProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF141414),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // HEADER
              Padding(
                padding:  EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 5,
                ),
                child: HomeHeader(
                  onSearchTap: onSearchTap,
                ),
              ),

             SizedBox(height: 5),

              // FEATURED + TRENDING
              trending.when(
                loading: () =>  Center(
                  child: CircularProgressIndicator(),
                ),

                error: (error, stackTrace) => Center(
                  child: Text(
                    error.toString(),
                    style:  TextStyle(color: Colors.white),
                  ),
                ),

                data: (movies) {

                  if (movies.isEmpty) {
                    return const SizedBox();
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      FeaturedMovieBanner(
                        movies: movies,
                      ),

                      const SizedBox(height: 25),

                      MovieSection(
                        title: 'Trending Now',
                        movies: movies,
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 30),

              // POPULAR
              popular.when(
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
                error: (error, stackTrace) => const SizedBox(),

                data: (movies) => MovieSection(
                  title: 'Popular on Cineflix',
                  movies: movies,
                ),
              ),

              const SizedBox(height: 30),

              // TOP RATED
              topRated.when(
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
                error: (error, stackTrace) => const SizedBox(),

                data: (movies) => MovieSection(
                  title: 'Top Rated',
                  movies: movies,
                ),
              ),

              const SizedBox(height: 30),

              // UPCOMING
              upcoming.when(
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
                error: (error, stackTrace) => const SizedBox(),

                data: (movies) => MovieSection(
                  title: 'Upcoming Movies',
                  movies: movies,
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
