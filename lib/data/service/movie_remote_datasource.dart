import 'package:cineflix/core/network/dio_client.dart';
import 'package:cineflix/data/model/movie_model.dart';
import 'package:dio/dio.dart';

class MovieRemoteDataSource {

  Future<List<MovieModel>> fetchMovies(
    String endpoint,
  ) async {
    try {
      final response = await DioClient.dio.get(endpoint);
      final List movies = response.data['results'];
      return movies.map((e) {
        return MovieModel.fromJson(e);
      }).toList();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['status_message'] ??
            e.message ??
            'Something went wrong',
      );
    }
  }

  // Popular Movies
  Future<List<MovieModel>> getPopularMovies() {
    return fetchMovies('/movie/popular');
  }

  // Trending Movies
  Future<List<MovieModel>> getTrendingMovies() {
    return fetchMovies('/trending/movie/week');
  }

  // Top Rated Movies
  Future<List<MovieModel>> getTopRatedMovies() {
    return fetchMovies('/movie/top_rated');
  }

  // Upcoming Movies
  Future<List<MovieModel>> getUpcomingMovies() {
    return fetchMovies('/movie/upcoming');
  }

  // Search Movies
  Future<List<MovieModel>> searchMovies(String query) async {
    try {
      final response = await DioClient.dio.get(
        '/search/movie',
        queryParameters: {'query': query},
      );

      final List movies = response.data['results'];

      return movies.map((e) {
        return MovieModel.fromJson(e);
      }).toList();

    } on DioException catch (e) {
      throw Exception(
        e.response?.data['status_message'] ??
            e.message ??
            'Something went wrong',
      );
    }
  }
}
