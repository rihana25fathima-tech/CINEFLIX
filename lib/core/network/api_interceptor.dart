import 'package:cineflix/core/constants/api_constants.dart';
import 'package:dio/dio.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers["Authorization"] = "Bearer ${ApiConstants.accessToken}";
    options.headers["accept"] = "application/json";
    handler.next(options);
  }
}
