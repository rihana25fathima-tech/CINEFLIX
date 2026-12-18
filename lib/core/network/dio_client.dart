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

              print('REQUEST URL : ${options.uri}');
              print('REQUEST METHOD : ${options.method}');

              handler.next(options);
            },

            onResponse: (response, handler) {
              print('STATUS CODE : ${response.statusCode}');
              print('RESPONSE : ${response.data}');

              handler.next(response);
            },

            onError: (error, handler) {
              print('ERROR : ${error.message}');

              handler.next(error);
            },
          ),
        );
}
