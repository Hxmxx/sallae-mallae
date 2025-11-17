import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'core/config/env_config.dart';
import 'core/utils/logger.dart';
import 'services/analytics/firebase_analytics_service.dart';
import 'services/notification/firebase_messaging_service.dart';
import 'services/firestore/firestore_service.dart';
import 'app.dart';

/// 백그라운드 메시지 핸들러
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  logger.i('백그라운드 메시지 처리: ${message.messageId}');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Firebase 초기화
  bool firebaseInitialized = false;
  try {
    await Firebase.initializeApp();
    firebaseInitialized = Firebase.apps.isNotEmpty;
    if (firebaseInitialized) {
      logger.i('✅ Firebase 초기화 완료');
    } else {
      logger.w('⚠️ Firebase 초기화 완료되었지만 앱이 생성되지 않았습니다');
    }
  } catch (e) {
    logger.e('❌ Firebase 초기화 실패: $e');
    // Firebase 초기화 실패 시에도 앱은 실행되도록 함
    // 개발 중에는 이 오류를 확인하고 GoogleService-Info.plist를 확인하세요
  }
  
  // Firebase가 초기화된 경우에만 Firebase 서비스 초기화
  if (firebaseInitialized) {
    // Firebase Messaging 백그라운드 핸들러 등록
    try {
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    } catch (e) {
      logger.e('Firebase Messaging 핸들러 등록 실패: $e');
    }
    
    // Firebase 서비스 초기화 (에러 핸들링 포함)
    try {
      await FirebaseMessagingService.initialize();
    } catch (e) {
      logger.e('Firebase Messaging 초기화 실패: $e');
    }
    
    try {
      await FirestoreService.initialize();
    } catch (e) {
      logger.e('Firestore 초기화 실패: $e');
    }
    
    // Analytics 앱 열기 이벤트 (에러 핸들링 포함)
    try {
      await FirebaseAnalyticsService.logAppOpen();
    } catch (e) {
      logger.e('Analytics 이벤트 로깅 실패: $e');
    }
  } else {
    logger.w('⚠️ Firebase가 초기화되지 않아 Firebase 서비스를 사용할 수 없습니다');
  }
  
  // 환경 변수 로드 (에러 핸들링 포함)
  try {
    await EnvConfig.load();
  } catch (e) {
    logger.w('⚠️ 환경 변수 로드 실패: $e (.env 파일이 없을 수 있습니다)');
  }
  
  logger.i('🚀 앱 시작');
  
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}
