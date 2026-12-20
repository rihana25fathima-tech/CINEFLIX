
import 'package:cineflix/features/home/viewmodels/movie_provider.dart';
import 'package:cineflix/features/home/widgets/home_headers.dart';
import 'package:cineflix/features/home/widgets/movie_async_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  final VoidCallback onSearchTap;

  const HomeScreen({super.key, required this.onSearchTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trending = ref.watch(trendingMovieProvider);
    final popular = ref.watch(popularMovieProvider);
    final topRated = ref.watch(topRatedMovieProvider);
    final upcoming = ref.watch(upcomingMovieProvider);

    return Scaffold(
      backgroundColor: Color(0xFF141414),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                child: HomeHeader(onSearchTap: onSearchTap),
              ),
              SizedBox(height: 5),

              MovieAsyncSection(
                movies: trending,
                title: 'Trending Now',
                showBanner: true,
              ),

              SizedBox(height: 30),

              MovieAsyncSection(
                movies: popular,
                title: 'Popular on Cineflix',
              ),
              SizedBox(height: 30),

              MovieAsyncSection(
                movies: topRated,
                title: 'Top Rated',
              ),
              SizedBox(height: 30),

              MovieAsyncSection(
                movies: upcoming,
                title: 'Upcoming Movies',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
