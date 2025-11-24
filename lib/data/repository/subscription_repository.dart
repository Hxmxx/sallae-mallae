import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/dio_interceptor.dart';
import '../source/remote/lh_api_client.dart';
import '../source/local/app_database.dart';
import '../model/subscription_notice_model.dart';
import '../../core/utils/logger.dart';
import '../../core/config/env_config.dart';

// Dio Provider
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio();
  dio.interceptors.add(CustomDioInterceptor());
  // 필요한 경우 타임아웃 등 설정
  dio.options.connectTimeout = const Duration(seconds: 5);
  dio.options.receiveTimeout = const Duration(seconds: 3);
  return dio;
});

// API Client Provider
final lhApiClientProvider = Provider<LhApiClient>((ref) {
  final dio = ref.watch(dioProvider);
  return LhApiClient(dio);
});

// Repository Interface
abstract class SubscriptionRepository {
  Future<List<SubscriptionNotice>> getSubscriptionNotices({required int page, required int perPage, String? query});
}

// Repository Implementation
class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final LhApiClient _apiClient;
  final AppDatabase _db;

  SubscriptionRepositoryImpl(this._apiClient, this._db);

  @override
  Future<List<SubscriptionNotice>> getSubscriptionNotices({required int page, required int perPage, String? query}) async {
    try {
      // 1. API 호출
      final response = await _apiClient.getSubscriptionNotices(
        page: page,
        perPage: perPage,
        serviceKey: EnvConfig.publicDataApiKey,
        houseName: query,
      );
      
      // 2. 로컬 DB에 저장 (캐싱)
      // 기존 즐겨찾기 상태 보존을 위해 현재 DB 데이터 조회
      final existingNotices = await _db.getAllNotices();
      final favoriteMap = {
        for (var notice in existingNotices) 
          '${notice.pblancNo}-${notice.houseManageNo}': notice.isFavorite
      };

      // API 모델 -> DB 엔티티 변환
      final entities = response.data.map((notice) {
        final key = '${notice.pblancNo}-${notice.houseManageNo}';
        final isFavorite = favoriteMap[key] ?? false;
        
        return SubscriptionNoticeEntity(
          pblancNo: notice.pblancNo,
          houseManageNo: notice.houseManageNo,
          houseName: notice.houseName,
          supplyAddress: notice.supplyAddress,
          recruitmentDate: notice.recruitmentDate,
          winnerAnnouncementDate: notice.winnerAnnouncementDate,
          contractStartDate: notice.contractStartDate,
          contractEndDate: notice.contractEndDate,
          totalSupplyHouseholdCount: notice.totalSupplyHouseholdCount,
          isFavorite: isFavorite,
        );
      }).toList();
      
      await _db.insertNotices(entities);
      
      // 반환값에도 즐겨찾기 상태 적용
      return response.data.map((notice) {
        final key = '${notice.pblancNo}-${notice.houseManageNo}';
        return notice.copyWith(isFavorite: favoriteMap[key] ?? false);
      }).toList();
    } catch (e) {
      // 3. 에러 발생 시 로컬 DB에서 데이터 조회 (오프라인 지원)
      logger.e('API 호출 실패, 로컬 데이터 사용: $e');
      final localData = await _db.getAllNotices();
      
      // DB 엔티티 -> API 모델 변환
      if (localData.isNotEmpty) {
        return localData.map((entity) => SubscriptionNotice(
          pblancNo: entity.pblancNo,
          houseManageNo: entity.houseManageNo,
          houseName: entity.houseName,
          supplyAddress: entity.supplyAddress,
          recruitmentDate: entity.recruitmentDate,
          winnerAnnouncementDate: entity.winnerAnnouncementDate,
          contractStartDate: entity.contractStartDate,
          contractEndDate: entity.contractEndDate,
          totalSupplyHouseholdCount: entity.totalSupplyHouseholdCount,
          isFavorite: entity.isFavorite,
        )).toList();
      }
      rethrow;
    }
  }
}

// Repository Provider
final subscriptionRepositoryProvider = Provider<SubscriptionRepository>((ref) {
  final apiClient = ref.watch(lhApiClientProvider);
  final db = ref.watch(appDatabaseProvider);
  return SubscriptionRepositoryImpl(apiClient, db);
});
