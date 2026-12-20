import 'package:cineflix/data/model/movie_model.dart';
import 'package:cineflix/data/service/movie_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final movieServiceProvider = Provider<MovieService>((ref) {
  return MovieService();
},);

final searchProvider = FutureProvider.family<List<MovieModel>,String>((ref, query) {
  return ref.read(movieServiceProvider).searchmovie(query);
},);
final searchQueryProvider = StateProvider<String>((ref) {
  return '';
});