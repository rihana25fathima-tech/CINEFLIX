import 'package:cineflix/data/model/movie_model.dart';
import 'package:cineflix/data/repositories/movie_repostary.dart';
import 'package:cineflix/data/service/movie_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Service Provider
final movieServiceProvider = Provider<MovieService>((ref) {
  return MovieService();
});

// Repository Provider
final movieRepositoryProvider = Provider<MovieRepostary>((ref) {
  final service = ref.watch(movieServiceProvider);
  return MovieRepostary(movieService: service);
});

// Popular Movies ViewModel
class PopularMovieViewModel extends AsyncNotifier<List<MovieModel>> {
  @override
  Future<List<MovieModel>> build() async {
    final repository = ref.watch(movieRepositoryProvider);
    return repository.getPopularMovies();
  }
}

final popularMovieProvider =
    AsyncNotifierProvider<PopularMovieViewModel, List<MovieModel>>(
  PopularMovieViewModel.new,
);

// Trending Movies ViewModel
class TrendingMovieViewModel extends AsyncNotifier<List<MovieModel>> {
  @override
  Future<List<MovieModel>> build() async {
    final repository = ref.watch(movieRepositoryProvider);
    return repository.getTrendingMovies();
  }
}

final trendingMovieProvider =
    AsyncNotifierProvider<TrendingMovieViewModel, List<MovieModel>>(
  TrendingMovieViewModel.new,
);

// Top Rated Movies ViewModel
class TopRatedMovieViewModel extends AsyncNotifier<List<MovieModel>> {
  @override
  Future<List<MovieModel>> build() async {
    final repository = ref.watch(movieRepositoryProvider);
    return repository.getTopRatedMovies();
  }
}

final topRatedMovieProvider =
    AsyncNotifierProvider<TopRatedMovieViewModel, List<MovieModel>>(
  TopRatedMovieViewModel.new,
);

// Upcoming Movies ViewModel
class UpcomingMovieViewModel extends AsyncNotifier<List<MovieModel>> {
  @override
  Future<List<MovieModel>> build() async {
    final repository = ref.watch(movieRepositoryProvider);
    return repository.getUpcomingMovies();
  }
}

final upcomingMovieProvider =
    AsyncNotifierProvider<UpcomingMovieViewModel, List<MovieModel>>(
  UpcomingMovieViewModel.new,
);