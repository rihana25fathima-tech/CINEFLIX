import 'dart:developer';

import 'package:dio/dio.dart';

import '../constants/api_constants.dart';

class DioClient {
  static final Dio dio =
      Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            connectTimeout: Duration(seconds: 15),
            receiveTimeout: Duration(seconds: 15),
            headers: {
              "Accept": "application/json",
              "Content-Type": "application/json",
            },
          ),
        )
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              options.headers["Authorization"] =
                  "Bearer ${ApiConstants.accessToken}";

              log('REQUEST URL : ${options.uri}');
              log('REQUEST METHOD : ${options.method}');
              handler.next(options);
            },

            onResponse: (response, handler) {
              log('STATUS CODE : ${response.statusCode}');
              log('RESPONSE : ${response.data}');
              handler.next(response);
            },

            onError: (error, handler) {
              log('ERROR : ${error.message}');
              handler.next(error);
            },
          ),
        );
}
