import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../model/subscription_notice_model.dart';

part 'lh_api_client.g.dart';

@RestApi(baseUrl: "https://api.odcloud.kr/api")
abstract class LhApiClient {
  factory LhApiClient(Dio dio, {String baseUrl}) = _LhApiClient;

  // LH 청약 공고 조회 API (예시 엔드포인트, 실제 API 문서 확인 필요)
  // 공공데이터 포털의 실제 엔드포인트와 파라미터에 맞춰 수정 필요
  @GET("/ApplyhomeInfoDetailSvc/v1/getAPTLttotPblancDetail")
  Future<SubscriptionNoticeResponse> getSubscriptionNotices({
    @Query("page") required int page,
    @Query("perPage") required int perPage,
    @Query("serviceKey") required String serviceKey,
    @Query("cond[HOUSE_NM::LIKE]") String? houseName, // 검색어 파라미터 추가 (공공데이터 표준 패턴 가정)
  });
}
