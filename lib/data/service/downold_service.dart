import 'dart:convert';

import 'package:cineflix/data/model/movie_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DownoldService {
  Future<void>saveMovie(MovieModel movie)async{
  final pref = await SharedPreferences.getInstance();
  //get save movie 
  final saveMovie = pref.getStringList('downold_movies') ??[];
  //check duplicate
  final alreadySaved = saveMovie.any((element) {
    final data = jsonDecode(element);
    return data["id"] == movie.id;
  },);
  if(alreadySaved)return;
   // Convert movie into JSON
    final movieJson = jsonEncode({
      'id': movie.id,
      'title': movie.title,
      'overview': movie.overview,
      'poster_path': movie.posterPath,
      'backdrop_path': movie.backdropPath,
      'vote_average': movie.voteAverage,
      'release_date': movie.releaseDate,
    });
    //savemovie
    saveMovie.add(movieJson);
    await pref.setStringList("downold_movies", saveMovie);
  }
  //get
  Future<List<MovieModel>> getMovie ()async{
  final prefs = await SharedPreferences.getInstance();
  final saveMovies = prefs.getStringList("downold_movies")??[];
  return saveMovies.map((e) {
    final data = jsonDecode(e);
    return MovieModel.fromJson(data);
  },).toList();
  }
  //delete
  Future<void> deleteMovie(int id) async {
  final prefs = await SharedPreferences.getInstance();

  final saveMovies = prefs.getStringList('downold_movies') ?? [];

  saveMovies.removeWhere((element) {
    final data = jsonDecode(element);
    return data['id'] == id;
  });

  await prefs.setStringList('downold_movies', saveMovies);
}
}