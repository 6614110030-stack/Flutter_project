import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
    options.headers['x-goog-api-key'] = apiKey;
    handler.next(options);
  }
}

class LoggingInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('[DIO] ${response.requestOptions.method} ${response.requestOptions.uri} => ${response.statusCode}');
    handler.next(response);
  }
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('[DIO ERROR] ${err.requestOptions.method} ${err.requestOptions.uri} => ${err.response?.statusCode}');
    handler.next(err);
  }
}

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Map DioError to Failure if needed
    handler.next(err);
  }
}
