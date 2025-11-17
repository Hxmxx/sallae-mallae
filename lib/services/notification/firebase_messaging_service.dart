import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../../core/utils/logger.dart';

/// Firebase Cloud Messaging 서비스
class FirebaseMessagingService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  /// FCM 인스턴스 가져오기
  static FirebaseMessaging get instance => _messaging;

  /// 초기화
  static Future<void> initialize() async {
    try {
      // 알림 권한 요청
      await _requestPermission();

      // FCM 토큰 가져오기
      await _getToken();

      // 토큰 갱신 리스너
      _setupTokenRefreshListener();

      // 포그라운드 메시지 핸들러
      FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

      // 백그라운드 메시지 핸들러
      FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);

      // 앱이 종료된 상태에서 알림을 탭한 경우
      final initialMessage = await _messaging.getInitialMessage();
      if (initialMessage != null) {
        _handleBackgroundMessage(initialMessage);
      }

      // 로컬 알림 초기화
      await _initializeLocalNotifications();

      logger.i('Firebase Messaging 초기화 완료');
    } catch (e) {
      logger.e('Firebase Messaging 초기화 실패: $e');
    }
  }

  /// 알림 권한 요청
  static Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    logger.i('알림 권한 상태: ${settings.authorizationStatus}');
  }

  /// FCM 토큰 가져오기
  static Future<String?> _getToken() async {
    try {
      final token = await _messaging.getToken();
      logger.i('FCM 토큰: $token');
      return token;
    } catch (e) {
      logger.e('FCM 토큰 가져오기 실패: $e');
      return null;
    }
  }

  /// 토큰 갱신 리스너 설정
  static void _setupTokenRefreshListener() {
    _messaging.onTokenRefresh.listen((newToken) {
      logger.i('FCM 토큰 갱신: $newToken');
      // 서버에 새 토큰 전송하는 로직 추가 가능
    });
  }

  /// 포그라운드 메시지 핸들러
  static Future<void> _handleForegroundMessage(RemoteMessage message) async {
    logger.i('포그라운드 메시지 수신: ${message.messageId}');
    logger.d('제목: ${message.notification?.title}');
    logger.d('내용: ${message.notification?.body}');

    // 로컬 알림 표시
    if (message.notification != null) {
      await _showLocalNotification(message);
    }
  }

  /// 백그라운드 메시지 핸들러
  static void _handleBackgroundMessage(RemoteMessage message) {
    logger.i('백그라운드 메시지 수신: ${message.messageId}');
    // 특정 화면으로 이동하는 로직 추가 가능
  }

  /// 로컬 알림 초기화
  static Future<void> _initializeLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (details) {
        logger.i('로컬 알림 탭: ${details.id}');
      },
    );
  }

  /// 로컬 알림 표시
  static Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;

    const androidDetails = AndroidNotificationDetails(
      'sallae_mallae_channel',
      '살래말래 알림',
      channelDescription: 'LH 청약 관련 알림을 받습니다',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      details,
    );
  }

  /// 토큰 가져오기 (공개 메서드)
  static Future<String?> getToken() async {
    return await _getToken();
  }

  /// 토큰 삭제
  static Future<void> deleteToken() async {
    try {
      await _messaging.deleteToken();
      logger.i('FCM 토큰 삭제 완료');
    } catch (e) {
      logger.e('FCM 토큰 삭제 실패: $e');
    }
  }

  /// 특정 토픽 구독
  static Future<void> subscribeToTopic(String topic) async {
    try {
      await _messaging.subscribeToTopic(topic);
      logger.i('토픽 구독: $topic');
    } catch (e) {
      logger.e('토픽 구독 실패: $e');
    }
  }

  /// 토픽 구독 해제
  static Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _messaging.unsubscribeFromTopic(topic);
      logger.i('토픽 구독 해제: $topic');
    } catch (e) {
      logger.e('토픽 구독 해제 실패: $e');
    }
  }
}

