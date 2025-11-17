import 'package:dio/dio.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/error_interceptor.dart';
import 'interceptors/logging_interceptor.dart';

class DioClient {
  static Dio? _instance;

  static Dio get instance {
    _instance ??= _createDio();
    return _instance!;
  }

  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'http://apis.data.go.kr/B552555',
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json; charset=UTF-8',
        },
        // 응답 데이터를 자동으로 디코딩
        responseType: ResponseType.json,
      ),
    );

    // Interceptor 추가 (순서 중요!)
    dio.interceptors.addAll([
      AuthInterceptor(),           // 1. 인증 (API 키 추가)
      LoggingInterceptor(),        // 2. 로깅
      ErrorInterceptor(),          // 3. 에러 처리
    ]);

    return dio;
  }

  /// 싱글톤 초기화 (테스트용)
  static void reset() {
    _instance = null;
  }
}
