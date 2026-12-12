import 'package:cineflix/data/model/movie_model.dart';
import 'package:cineflix/data/service/movie_service.dart';

class MovieRepostary {
  final MovieService movieService;
  MovieRepostary({
    required this.movieService,
  });
  Future<List<MovieModel>>getpopularMovie()async{
  return await movieService.getpopularMovie();
  }
}