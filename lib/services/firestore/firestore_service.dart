import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/datasources/remote/firebase/firestore_datasource.dart';
import '../../core/utils/logger.dart';

/// Firestore 서비스 (비즈니스 로직 레이어)
class FirestoreService {
  static final FirebaseFirestore _firestore = FirestoreDatasource.instance;

  /// Firestore 설정 초기화
  static Future<void> initialize() async {
    try {
      // Firestore 설정 (캐시 활성화, 네트워크 지속성 활성화)
      _firestore.settings = const Settings(
        persistenceEnabled: true,
        cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
      );
      
      logger.i('Firestore 초기화 완료');
    } catch (e) {
      logger.e('Firestore 초기화 실패: $e');
    }
  }

  /// 사용자 프로필 저장
  static Future<void> saveUserProfile({
    required String userId,
    required String email,
    Map<String, dynamic>? additionalData,
  }) async {
    try {
      final data = {
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        if (additionalData != null) ...additionalData,
      };
      
      await FirestoreDatasource.createDocument('users/$userId', data);
      logger.i('사용자 프로필 저장 완료: $userId');
    } catch (e) {
      logger.e('사용자 프로필 저장 실패: $e');
      rethrow;
    }
  }

  /// 사용자 프로필 가져오기
  static Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    try {
      return await FirestoreDatasource.getDocument('users/$userId');
    } catch (e) {
      logger.e('사용자 프로필 가져오기 실패: $e');
      rethrow;
    }
  }

  /// 즐겨찾기 추가
  static Future<void> addFavorite({
    required String userId,
    required String apartmentId,
    required String apartmentName,
    Map<String, dynamic>? additionalData,
  }) async {
    try {
      final data = {
        'apartmentId': apartmentId,
        'apartmentName': apartmentName,
        'createdAt': FieldValue.serverTimestamp(),
        if (additionalData != null) ...additionalData,
      };
      
      await FirestoreDatasource.createDocument(
        'favorites/$userId/items/$apartmentId',
        data,
      );
      logger.i('즐겨찾기 추가 완료: $apartmentName');
    } catch (e) {
      logger.e('즐겨찾기 추가 실패: $e');
      rethrow;
    }
  }

  /// 즐겨찾기 목록 가져오기
  static Future<List<Map<String, dynamic>>> getFavorites(String userId) async {
    try {
      return await FirestoreDatasource.getCollection(
        'favorites/$userId/items',
        queryBuilder: (query) => query.orderBy('createdAt', descending: true),
      );
    } catch (e) {
      logger.e('즐겨찾기 목록 가져오기 실패: $e');
      rethrow;
    }
  }

  /// 즐겨찾기 삭제
  static Future<void> removeFavorite({
    required String userId,
    required String apartmentId,
  }) async {
    try {
      await FirestoreDatasource.deleteDocument(
        'favorites/$userId/items/$apartmentId',
      );
      logger.i('즐겨찾기 삭제 완료: $apartmentId');
    } catch (e) {
      logger.e('즐겨찾기 삭제 실패: $e');
      rethrow;
    }
  }

  /// 가점 계산 기록 저장
  static Future<void> saveScoreHistory({
    required String userId,
    required String apartmentId,
    required int score,
    Map<String, dynamic>? additionalData,
  }) async {
    try {
      final scoreId = _firestore.collection('scores/$userId/history').doc().id;
      final data = {
        'apartmentId': apartmentId,
        'score': score,
        'calculatedAt': FieldValue.serverTimestamp(),
        if (additionalData != null) ...additionalData,
      };
      
      await FirestoreDatasource.createDocument(
        'scores/$userId/history/$scoreId',
        data,
      );
      logger.i('가점 계산 기록 저장 완료: $score');
    } catch (e) {
      logger.e('가점 계산 기록 저장 실패: $e');
      rethrow;
    }
  }

  /// 가점 계산 기록 가져오기
  static Future<List<Map<String, dynamic>>> getScoreHistory(
    String userId, {
    int? limit,
  }) async {
    try {
      return await FirestoreDatasource.getCollection(
        'scores/$userId/history',
        queryBuilder: (query) => query.orderBy('calculatedAt', descending: true),
        limit: limit,
      );
    } catch (e) {
      logger.e('가점 계산 기록 가져오기 실패: $e');
      rethrow;
    }
  }

  /// FCM 토큰 저장
  static Future<void> saveFcmToken({
    required String userId,
    required String token,
  }) async {
    try {
      final data = {
        'token': token,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      
      await FirestoreDatasource.createDocument('fcm_tokens/$userId', data);
      logger.i('FCM 토큰 저장 완료: $userId');
    } catch (e) {
      logger.e('FCM 토큰 저장 실패: $e');
      rethrow;
    }
  }

  /// 실시간 즐겨찾기 스트림
  static Stream<QuerySnapshot> streamFavorites(String userId) {
    return FirestoreDatasource.streamCollection(
      'favorites/$userId/items',
      queryBuilder: (query) => query.orderBy('createdAt', descending: true),
    );
  }
}

