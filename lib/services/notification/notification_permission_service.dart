import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/utils/logger.dart';

class NotificationPermissionService {
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  /// 알림 권한 요청
  Future<bool> requestPermission() async {
    try {
      // iOS 로컬 알림 권한
      final iosSettings = await _localNotifications
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          );

      logger.i('알림 권한 요청 결과: $iosSettings');
      return iosSettings ?? false;
    } catch (e) {
      logger.e('알림 권한 요청 실패: $e');
      return false;
    }
  }

  /// 권한 상태 확인
  Future<bool> isPermissionGranted() async {
    final status = await Permission.notification.status;
    return status.isGranted;
  }

  /// 설정 화면으로 이동
  Future<void> openSettings() async {
    await openAppSettings();
  }
}
