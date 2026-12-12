import 'package:cineflix/data/model/movie_model.dart';
import 'package:cineflix/data/repositories/movie_repostary.dart';
import 'package:cineflix/data/service/movie_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final movieServiceProvider = Provider<MovieService>((ref) {
  return MovieService();
},);

final movieRepositoryProvider = Provider<MovieRepostary>((ref) {
  final service = ref.watch(movieServiceProvider);

  return MovieRepostary(movieService: service);
});

class HomeViewModel extends AsyncNotifier<List<MovieModel>> {
  @override
  Future<List<MovieModel>> build() async {
    final repository = ref.watch(movieRepositoryProvider);

    return repository.getpopularMovie();
  }
}

final homeViewModelProvider =
    AsyncNotifierProvider<HomeViewModel, List<MovieModel>>(
  HomeViewModel.new,
);

