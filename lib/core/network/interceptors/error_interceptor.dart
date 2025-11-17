import 'package:dio/dio.dart';
import '../../utils/logger.dart';

/// 에러 처리 Interceptor
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    String errorMessage;

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        errorMessage = '서버 연결 시간이 초과되었습니다.';
        break;

      case DioExceptionType.badResponse:
        errorMessage = _handleStatusCode(err.response?.statusCode);
        break;

      case DioExceptionType.cancel:
        errorMessage = '요청이 취소되었습니다.';
        break;

      case DioExceptionType.connectionError:
        errorMessage = '네트워크 연결을 확인해주세요.';
        break;

      case DioExceptionType.unknown:
        errorMessage = '알 수 없는 오류가 발생했습니다.';
        break;

      default:
        errorMessage = '오류가 발생했습니다: ${err.message}';
    }

    logger.e('🔥 에러 처리: $errorMessage');

    return handler.next(err);
  }

  String _handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return '잘못된 요청입니다.';
      case 401:
        return 'API 키가 유효하지 않습니다.';
      case 403:
        return '접근 권한이 없습니다.';
      case 404:
        return '요청한 데이터를 찾을 수 없습니다.';
      case 500:
        return '서버 오류가 발생했습니다.';
      case 503:
        return '서비스를 일시적으로 사용할 수 없습니다.';
      default:
        return '서버 오류 (코드: $statusCode)';
    }
  }
}