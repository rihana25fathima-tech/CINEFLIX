import 'package:dio/dio.dart';
import 'api_interceptor.dart';
import '../constants/api_constants.dart';

class DioClient {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout:  Duration(seconds: 15),
      receiveTimeout: Duration(seconds: 15),
      headers: {
        "accept" :"application/json",
      }
    ),

  )..interceptors.add(ApiInterceptor());
}