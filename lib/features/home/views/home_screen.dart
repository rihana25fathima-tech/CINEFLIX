import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../viewmodels/home_viewmodel.dart';
import '../widgets/home_header.dart';
import '../widgets/featured_movie_banner.dart';
import '../widgets/movie_section.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movies = ref.watch(homeViewModelProvider);

    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: movies.when(
          loading: () {
            return  Center(
              child: CircularProgressIndicator(
                color: Colors.red,
              ),
            );
          },

          error: (error, stackTrace) {
            return Center(
              child: Padding(
                padding:  EdgeInsets.all(20),
                child: Text(
                  error.toString(),
                  style:  TextStyle(
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          },

          data: (movieList) {
            if (movieList.isEmpty) {
              return  Center(
                child: Text(
                  'No movies found',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            return SingleChildScrollView(
              child: Padding(
                padding:  EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     HomeHeader(),

                     SizedBox(height: 25),

                    FeaturedMovieBanner(
                      movie: movieList.first,
                    ),

                     SizedBox(height: 30),

                    MovieSection(
                      title: 'Popular Movies',
                      movies: movieList,
                    ),

                     SizedBox(height: 25),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}