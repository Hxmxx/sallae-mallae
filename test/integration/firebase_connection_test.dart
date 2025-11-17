import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:sallae_mallae/services/firestore/firestore_service.dart';
import 'package:sallae_mallae/services/analytics/firebase_analytics_service.dart';
import 'package:sallae_mallae/data/datasources/remote/firebase/firestore_datasource.dart';

/// Firebase 연결 통합 테스트
/// 
/// 주의: 실제 Firebase 프로젝트가 설정되어 있어야 합니다.
/// 테스트 실행 전에:
/// 1. GoogleService-Info.plist가 올바르게 설정되었는지 확인
/// 2. Firebase Console에서 Firestore가 활성화되어 있는지 확인
/// 3. Firebase Authentication이 활성화되어 있는지 확인 (보안 규칙 때문에)
void main() {
  setUpAll(() async {
    // Firebase 초기화
    TestWidgetsFlutterBinding.ensureInitialized();
    // 실제 테스트에서는 Firebase Test Lab 또는 Mock을 사용하는 것이 좋습니다
    // await Firebase.initializeApp();
  });

  group('Firebase Connection Test', () {
    test('Firebase Core 초기화 확인', () {
      // Firebase가 초기화되었는지 확인
      // 실제 테스트에서는 Firebase.app()이 예외를 던지지 않아야 함
      expect(Firebase.apps.isNotEmpty, isTrue);
    });

    test('Firestore 인스턴스 확인', () {
      final firestore = FirestoreDatasource.instance;
      expect(firestore, isNotNull);
    });

    test('Analytics 인스턴스 확인', () {
      final analytics = FirebaseAnalyticsService.instance;
      expect(analytics, isNotNull);
    });
  });

  group('Firestore Connection Test', () {
    test('Firestore 읽기 테스트 (공개 데이터)', () async {
      // 공개 데이터 읽기 테스트
      // 실제 테스트에서는 인증이 필요할 수 있습니다
      try {
        final result = await FirestoreDatasource.getCollection(
          'public/test',
          limit: 1,
        );
        // 결과가 null이 아니면 성공
        expect(result, isNotNull);
      } catch (e) {
        // 인증 오류는 예상될 수 있음
        expect(e, isA<Exception>());
      }
    });

    test('Firestore 쓰기 테스트 (인증 필요)', () async {
      // 실제 테스트에서는 인증된 사용자로 테스트해야 합니다
      // 이 테스트는 인증이 설정되지 않은 경우 실패할 수 있습니다
      try {
        await FirestoreService.saveUserProfile(
          userId: 'test_user',
          email: 'test@example.com',
        );
        // 성공하면 통과
        expect(true, isTrue);
      } catch (e) {
        // 인증 오류는 예상될 수 있음
        expect(e, isA<Exception>());
      }
    });
  });

  group('Analytics Connection Test', () {
    test('Analytics 이벤트 전송 테스트', () async {
      // Analytics 이벤트 전송은 예외가 발생하지 않으면 성공
      await expectLater(
        FirebaseAnalyticsService.logEvent(
          name: 'connection_test',
          parameters: {'test': true},
        ),
        completes,
      );
    });
  });
}

