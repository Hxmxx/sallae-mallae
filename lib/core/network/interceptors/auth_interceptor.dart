import 'package:dio/dio.dart';
import '../../config/env_config.dart';
import '../../utils/logger.dart';

/// API 키 자동 추가 Interceptor
class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // 모든 요청에 serviceKey 자동 추가
    if (!options.queryParameters.containsKey('serviceKey')) {
      try {
        final apiKey = EnvConfig.publicDataApiKey;
        options.queryParameters['serviceKey'] = apiKey;
        logger.d('✅ API 키 자동 추가: ${apiKey.substring(0, 10)}...');
      } catch (e) {
        logger.e('❌ API 키를 찾을 수 없습니다: $e');
      }
    }

    return handler.next(options);
  }
}