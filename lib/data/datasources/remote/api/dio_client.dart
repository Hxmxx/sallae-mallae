import 'package:dio/dio.dart';
import '../../../../core/config/env_config.dart';
import '../../../../core/utils/logger.dart';

/// Dio HTTP 클라이언트 설정
class DioClient {
  static Dio create() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    // 로깅 Interceptor
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (obj) => logger.d(obj),
      ),
    );

    // API 키 자동 추가 Interceptor
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // 쿼리 파라미터에 serviceKey가 없으면 추가
          if (!options.queryParameters.containsKey('serviceKey')) {
            options.queryParameters['serviceKey'] = EnvConfig.publicDataApiKey;
          }
          
          logger.i('🌐 API 요청: ${options.method} ${options.path}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          logger.i('✅ API 응답: ${response.statusCode} ${response.requestOptions.path}');
          return handler.next(response);
        },
        onError: (error, handler) {
          logger.e('❌ API 에러: ${error.message}');
          logger.e('URL: ${error.requestOptions.uri}');
          
          if (error.response != null) {
            logger.e('상태 코드: ${error.response?.statusCode}');
            logger.e('응답 데이터: ${error.response?.data}');
          }
          
          return handler.next(error);
        },
      ),
    );

    return dio;
  }
}