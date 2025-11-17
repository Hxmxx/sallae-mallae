import 'package:dio/dio.dart';
import '../../utils/logger.dart';

/// 상세 로깅 Interceptor
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    logger.i('');
    logger.i('┌─────────────────────────────────────────────────');
    logger.i('│ 🌐 API 요청');
    logger.i('├─────────────────────────────────────────────────');
    logger.i('│ Method: ${options.method}');
    logger.i('│ URL: ${options.uri}');
    
    if (options.queryParameters.isNotEmpty) {
      logger.d('│ Query Parameters:');
      options.queryParameters.forEach((key, value) {
        // API 키는 일부만 출력
        if (key == 'serviceKey') {
          logger.d('│   $key: ${value.toString().substring(0, 10)}...');
        } else {
          logger.d('│   $key: $value');
        }
      });
    }
    
    if (options.headers.isNotEmpty) {
      logger.d('│ Headers: ${options.headers}');
    }
    
    logger.i('└─────────────────────────────────────────────────');

    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.i('');
    logger.i('┌─────────────────────────────────────────────────');
    logger.i('│ ✅ API 응답');
    logger.i('├─────────────────────────────────────────────────');
    logger.i('│ Status Code: ${response.statusCode}');
    logger.i('│ URL: ${response.requestOptions.uri}');
    
    if (response.data != null) {
      logger.d('│ Response Data:');
      logger.d('│ ${response.data.toString().substring(0, 200)}...');
    }
    
    logger.i('└─────────────────────────────────────────────────');

    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logger.e('');
    logger.e('┌─────────────────────────────────────────────────');
    logger.e('│ ❌ API 에러');
    logger.e('├─────────────────────────────────────────────────');
    logger.e('│ Error Type: ${err.type}');
    logger.e('│ Error Message: ${err.message}');
    logger.e('│ URL: ${err.requestOptions.uri}');
    
    if (err.response != null) {
      logger.e('│ Status Code: ${err.response?.statusCode}');
      logger.e('│ Response Data: ${err.response?.data}');
    }
    
    logger.e('└─────────────────────────────────────────────────');

    return handler.next(err);
  }
}