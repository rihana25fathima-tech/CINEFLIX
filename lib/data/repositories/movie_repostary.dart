import 'package:cineflix/data/model/movie_model.dart';
import 'package:cineflix/data/service/movie_service.dart';

class MovieRepostary {
  final MovieService movieService;

  MovieRepostary({
    required this.movieService,
  });

  // Popular Movies
  Future<List<MovieModel>> getPopularMovies() async {
    return await movieService.getPopularMovies();
  }

  // Trending Movies
  Future<List<MovieModel>> getTrendingMovies() async {
    return await movieService.getTrendingMovies();
  }

  // Top Rated Movies
  Future<List<MovieModel>> getTopRatedMovies() async {
    return await movieService.getTopRatedMovies();
  }

  // Upcoming Movies
  Future<List<MovieModel>> getUpcomingMovies() async {
    return await movieService.getUpcomingMovies();
  }
}