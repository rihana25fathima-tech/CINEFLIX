import 'package:cineflix/features/home/viewmodels/movie_provider.dart';
import 'package:cineflix/features/home/widgets/category_list.dart';
import 'package:cineflix/features/home/widgets/featured_movie_banner.dart';
import 'package:cineflix/features/home/widgets/home_headers.dart';
import 'package:cineflix/features/home/widgets/movie_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trending = ref.watch(trendingMovieProvider);
    final popular = ref.watch(popularMovieProvider);
    final topRated = ref.watch(topRatedMovieProvider);
    final upcoming = ref.watch(upcomingMovieProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF080808),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             SizedBox(height: 15),
              HomeHeader(),
               SizedBox(height: 15),
              CategoryList(),
               SizedBox(height: 22),
              // Trending Movies
              trending.when(
                loading: () =>  Center(
                  child: CircularProgressIndicator(),
                ),
                error: (error, stackTrace) => Text(error.toString()),
                data: (data) {
                  
                if(data.isEmpty){
                  return SizedBox();
                }
                return Column(
                  children: [
                    FeaturedMovieBanner(movies: data),
                    SizedBox(height: 10,),
                 MovieSection(
                  title: 'Trending Movies',
                  movies: data,
                ),
                  ]);
            
                }
              ),

              SizedBox(height: 30),

              // Popular Movies
              popular.when(
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
                error: (error, stackTrace) => Text(error.toString()),
                data: (data) => MovieSection(
                  title: 'Popular Movies',
                  movies: data,
                ),
              ),

              const SizedBox(height: 30),

              // Top Rated Movies
              topRated.when(
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
                error: (error, stackTrace) => Text(error.toString()),
                data: (data) => MovieSection(
                  title: 'Top Rated',
                  movies: data,
                ),
              ),

              const SizedBox(height: 30),

              // Upcoming Movies
              upcoming.when(
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
                error: (error, stackTrace) => Text(error.toString()),
                data: (data) => MovieSection(
                  title: 'Upcoming Movies',
                  movies: data,
                ),
              ),

            SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}