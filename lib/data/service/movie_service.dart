import 'package:cineflix/core/network/dio_client.dart';
import 'package:cineflix/data/model/movie_model.dart';
import 'package:dio/dio.dart';

class MovieService {
  Future<List<MovieModel>>getpopularMovie()async{
 try{
  final response =await DioClient.dio.get('/movie/popular');
  final List movie =response.data['results'];
  return movie.map((e) {
    return MovieModel.fromJson(e);
  },).toList();
 }on DioException  catch (e){
  throw Exception(
    e.response?.data["status_messgae"]??
    e.message?? "somthing went wrong",
    );
 }
  }
}