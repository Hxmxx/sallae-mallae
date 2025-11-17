import 'package:flutter_test/flutter_test.dart';
import 'package:sallae_mallae/services/analytics/firebase_analytics_service.dart';

/// Firebase Analytics 통합 테스트
/// 
/// 주의: 실제 Firebase 프로젝트가 설정되어 있어야 합니다.
/// 테스트 실행 전에 GoogleService-Info.plist가 올바르게 설정되었는지 확인하세요.
void main() {
  setUpAll(() async {
    // Firebase 초기화 (테스트 환경)
    // 실제 테스트에서는 Firebase Test Lab 또는 Mock을 사용할 수 있습니다
    // TestWidgetsFlutterBinding.ensureInitialized();
    // await Firebase.initializeApp();
  });

  group('Firebase Analytics Service', () {
    test('Analytics 인스턴스가 null이 아님', () {
      final analytics = FirebaseAnalyticsService.instance;
      expect(analytics, isNotNull);
    });

    test('앱 열기 이벤트 로깅', () async {
      // 이벤트 로깅은 예외가 발생하지 않으면 성공으로 간주
      await expectLater(
        FirebaseAnalyticsService.logAppOpen(),
        completes,
      );
    });

    test('일정 조회 이벤트 로깅', () async {
      await expectLater(
        FirebaseAnalyticsService.logScheduleView(
          apartmentName: '테스트 단지',
        ),
        completes,
      );
    });

    test('가점 계산 이벤트 로깅', () async {
      await expectLater(
        FirebaseAnalyticsService.logScoreCalculation(
          score: 85,
          apartmentName: '테스트 단지',
        ),
        completes,
      );
    });

    test('단지 검색 이벤트 로깅', () async {
      await expectLater(
        FirebaseAnalyticsService.logApartmentSearch(
          query: '테스트 검색',
        ),
        completes,
      );
    });

    test('즐겨찾기 추가 이벤트 로깅', () async {
      await expectLater(
        FirebaseAnalyticsService.logFavoriteAdd(
          apartmentName: '테스트 단지',
        ),
        completes,
      );
    });

    test('커스텀 이벤트 로깅', () async {
      await expectLater(
        FirebaseAnalyticsService.logEvent(
          name: 'test_custom_event',
          parameters: {
            'param1': 'value1',
            'param2': 123,
          },
        ),
        completes,
      );
    });

    test('화면 뷰 로깅', () async {
      await expectLater(
        FirebaseAnalyticsService.logScreenView(
          screenName: 'TestScreen',
        ),
        completes,
      );
    });

    test('사용자 ID 설정', () async {
      await expectLater(
        FirebaseAnalyticsService.setUserId('test_user_123'),
        completes,
      );
    });

    test('사용자 속성 설정', () async {
      await expectLater(
        FirebaseAnalyticsService.setUserProperty(
          name: 'test_property',
          value: 'test_value',
        ),
        completes,
      );
    });
  });
}

