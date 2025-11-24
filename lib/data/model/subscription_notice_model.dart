import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_notice_model.freezed.dart';
part 'subscription_notice_model.g.dart';

@freezed
class SubscriptionNoticeResponse with _$SubscriptionNoticeResponse {
  const factory SubscriptionNoticeResponse({
    required int currentCount,
    required List<SubscriptionNotice> data,
    int? matchCount,
    required int page,
    required int perPage,
    required int totalCount,
  }) = _SubscriptionNoticeResponse;

  factory SubscriptionNoticeResponse.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionNoticeResponseFromJson(json);
}

@freezed
class SubscriptionNotice with _$SubscriptionNotice {
  const factory SubscriptionNotice({
    @JsonKey(name: 'HOUSE_MANAGE_NO') required String houseManageNo, // 주택관리번호
    @JsonKey(name: 'PBLANC_NO') required String pblancNo, // 공고번호
    @JsonKey(name: 'HOUSE_NM') required String houseName, // 주택명
    @JsonKey(name: 'HSSPLY_ADRES') required String supplyAddress, // 공급위치
    @JsonKey(name: 'RCRIT_PBLANC_DE') required String recruitmentDate, // 모집공고일
    @JsonKey(name: 'PRZWNER_PRESNATN_DE') required String winnerAnnouncementDate, // 당첨자발표일
    @JsonKey(name: 'CNTRCT_CNCLS_BGNDE') required String contractStartDate, // 계약시작일
    @JsonKey(name: 'CNTRCT_CNCLS_ENDDE') required String contractEndDate, // 계약종료일
    @JsonKey(name: 'TOT_SUPLY_HSHLDCO') int? totalSupplyHouseholdCount, // 공급세대수
    @Default(false) bool isFavorite,
  }) = _SubscriptionNotice;

  factory SubscriptionNotice.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionNoticeFromJson(json);
}
