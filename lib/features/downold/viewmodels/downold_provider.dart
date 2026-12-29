import 'package:cineflix/data/model/movie_model.dart';
import 'package:cineflix/data/service/downold_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final downoldServiceProvider = Provider<DownoldService>((ref) {
  return DownoldService();
});

class DownoldViewModel extends AsyncNotifier<List<MovieModel>> {
  @override
  Future<List<MovieModel>> build() async {
    return await ref.read(downoldServiceProvider).getMovie();
  }

  Future<void> loadDownolds() async {
    state = AsyncLoading();
    state = await AsyncValue.guard(() {
      return ref.read(downoldServiceProvider).getMovie();
    });
  }

  Future<bool> saveMovie(MovieModel movie) async {
    try {
      await ref.read(downoldServiceProvider).saveMovie(movie);
      await loadDownolds();
      return true;
    } catch (e, st) {
      state = AsyncError(e, st);
      return false;
    }
  }

  Future<void> deleteMovie(int id) async {
    state = await AsyncValue.guard(() async {
      await ref.read(downoldServiceProvider).deleteMovie(id);
      return await ref.read(downoldServiceProvider).getMovie();
    });
  }
}

final downoldProvider =
    AsyncNotifierProvider<DownoldViewModel, List<MovieModel>>(
      DownoldViewModel.new,
    );
