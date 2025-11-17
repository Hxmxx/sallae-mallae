import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import '../../core/utils/logger.dart';

/// Firebase Analytics 서비스
class FirebaseAnalyticsService {
  static FirebaseAnalytics? _analytics;

  /// Analytics 인스턴스 가져오기 (지연 초기화)
  static FirebaseAnalytics? get instance {
    if (_analytics == null && Firebase.apps.isNotEmpty) {
      try {
        _analytics = FirebaseAnalytics.instance;
      } catch (e) {
        logger.e('Analytics 인스턴스 생성 실패: $e');
        return null;
      }
    }
    return _analytics;
  }

  /// Firebase가 초기화되었는지 확인
  static bool get isInitialized => Firebase.apps.isNotEmpty && instance != null;

  /// 이벤트 로깅
  static Future<void> logEvent({
    required String name,
    Map<String, Object>? parameters,
  }) async {
    if (!isInitialized) {
      logger.w('Analytics가 초기화되지 않아 이벤트를 로깅할 수 없습니다: $name');
      return;
    }
    try {
      await instance!.logEvent(
        name: name,
        parameters: parameters,
      );
      logger.d('Analytics 이벤트 로깅: $name');
    } catch (e) {
      logger.e('Analytics 이벤트 로깅 실패: $e');
    }
  }

  /// 화면 뷰 로깅
  static Future<void> logScreenView({
    required String screenName,
    String? screenClass,
  }) async {
    if (!isInitialized) {
      logger.w('Analytics가 초기화되지 않아 화면 뷰를 로깅할 수 없습니다: $screenName');
      return;
    }
    try {
      await instance!.logScreenView(
        screenName: screenName,
        screenClass: screenClass ?? screenName,
      );
      logger.d('화면 뷰 로깅: $screenName');
    } catch (e) {
      logger.e('화면 뷰 로깅 실패: $e');
    }
  }

  /// 사용자 속성 설정
  static Future<void> setUserProperty({
    required String name,
    String? value,
  }) async {
    if (!isInitialized) {
      logger.w('Analytics가 초기화되지 않아 사용자 속성을 설정할 수 없습니다: $name');
      return;
    }
    try {
      await instance!.setUserProperty(name: name, value: value);
      logger.d('사용자 속성 설정: $name = $value');
    } catch (e) {
      logger.e('사용자 속성 설정 실패: $e');
    }
  }

  /// 사용자 ID 설정
  static Future<void> setUserId(String? userId) async {
    if (!isInitialized) {
      logger.w('Analytics가 초기화되지 않아 사용자 ID를 설정할 수 없습니다');
      return;
    }
    try {
      await instance!.setUserId(id: userId);
      logger.d('사용자 ID 설정: $userId');
    } catch (e) {
      logger.e('사용자 ID 설정 실패: $e');
    }
  }

  /// 앱 열기 이벤트
  static Future<void> logAppOpen() async {
    await logEvent(name: 'app_open');
  }

  /// 청약 일정 조회 이벤트
  static Future<void> logScheduleView({String? apartmentName}) async {
    await logEvent(
      name: 'schedule_view',
      parameters: {
        if (apartmentName != null) 'apartment_name': apartmentName,
      },
    );
  }

  /// 가점 계산 이벤트
  static Future<void> logScoreCalculation({
    required int score,
    String? apartmentName,
  }) async {
    await logEvent(
      name: 'score_calculation',
      parameters: {
        'score': score,
        if (apartmentName != null) 'apartment_name': apartmentName,
      },
    );
  }

  /// 단지 검색 이벤트
  static Future<void> logApartmentSearch({required String query}) async {
    await logEvent(
      name: 'apartment_search',
      parameters: {'query': query},
    );
  }

  /// 즐겨찾기 추가 이벤트
  static Future<void> logFavoriteAdd({required String apartmentName}) async {
    await logEvent(
      name: 'favorite_add',
      parameters: {'apartment_name': apartmentName},
    );
  }
}

