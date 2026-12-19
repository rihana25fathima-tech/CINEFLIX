import 'package:cineflix/core/theme/app_color.dart';
import 'package:cineflix/features/details/views/movi_details_screen.dart';
import 'package:cineflix/features/search/viewmodels/search_viewmodel.dart';
import 'package:cineflix/features/search/widget/search_movie.dart';
import 'package:cineflix/features/search/widget/search_textfield.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController searchController = TextEditingController();

  String searchQuery = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchResult = searchQuery.isEmpty
        ? null
        : ref.watch(searchProvider(searchQuery));

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: const Color(0xFF080808),
        title: Text('Search', style: TextStyle(color: Colors.white)),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchTextField(
              controller: searchController,
              onSubmitted: (value) {
                setState(() {
                  searchQuery = value.trim();
                });
              },
            ),

            SizedBox(height: 20),

            Expanded(
              child: searchResult == null
                  ? Center(
                      child: Text(
                        'Search for your favourite movies',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : searchResult.when(
                      loading: () => Center(child: CircularProgressIndicator()),

                      error: (error, stack) => Center(
                        child: Text(
                          'Something went wrong',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),

                      data: (movies) {
                        if (movies.isEmpty) {
                          return const Center(
                            child: Text(
                              'No movies found',
                              style: TextStyle(color: Colors.grey),
                            ),
                          );
                        }

                        return GridView.builder(
                          itemCount: movies.length,

                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 15,
                                childAspectRatio: 0.65,
                              ),

                          itemBuilder: (context, index) {
                            final movie = movies[index];
                            return SearchMovieCard(
                              movie: movie,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        MovieDetailsScreen(movie: movie),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
