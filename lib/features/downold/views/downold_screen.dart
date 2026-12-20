import 'package:cineflix/features/downold/viewmodels/downold_provider.dart';
import 'package:cineflix/features/downold/widgets/downold_movie_card.dart';
import 'package:cineflix/features/downold/widgets/empty_downold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DownloadScreen extends ConsumerWidget {
  const DownloadScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final downloads = ref.watch(downoldProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF080808),
      appBar: AppBar(
        backgroundColor: const Color(0xFF080808),
        title: const Text(
          'My Downloads',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: downloads.when(
        loading: () => Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text(
            'Something went wrong',
            style: TextStyle(color: Colors.white),
          ),
        ),
        data: (movies) {
          return movies.isEmpty
              ? EmptyDownloads()
              : ListView.builder(
                  padding: EdgeInsets.all(15),
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 10),
                      child: DownloadMovieCard(
                        movie: movies[index],
                        onDelete: () {
                          ref
                              .read(downoldProvider.notifier)
                              .deleteMovie(movies[index].id);
                        },
                      ),
                    );
                  },
                );
        },
      ),
    );
  }
}
