import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DioClient {
  final Dio _dio;

  DioClient() : _dio = Dio(BaseOptions(baseUrl: 'https://finnhub.io/api/v1')) {
    _dio.interceptors
      ..add(InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          options.queryParameters['token'] = dotenv.env['API_KEY'];
          // options.contentType = 'application/json';
          return handler.next(options);
        },
        onResponse: (Response<dynamic> response, ResponseInterceptorHandler handler) {
          return handler.next(response);
        },
        onError: (DioException e, ErrorInterceptorHandler handler) {
          return handler.next(e);
        },
      ))
      ..add(LogInterceptor());
  }

  Dio get dio => _dio;
}
