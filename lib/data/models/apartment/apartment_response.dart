import 'package:freezed_annotation/freezed_annotation.dart';

part 'apartment_response.freezed.dart';
part 'apartment_response.g.dart';

/// APT 분양정보 목록 응답
@freezed
class ApartmentListResponse with _$ApartmentListResponse {
  const factory ApartmentListResponse({
    required ResponseHeader header,
    required ApartmentListBody body,
  }) = _ApartmentListResponse;

  factory ApartmentListResponse.fromJson(Map<String, dynamic> json) =>
      _$ApartmentListResponseFromJson(json);
}

@freezed
class ResponseHeader with _$ResponseHeader {
  const factory ResponseHeader({
    required String resultCode,
    required String resultMsg,
  }) = _ResponseHeader;

  factory ResponseHeader.fromJson(Map<String, dynamic> json) =>
      _$ResponseHeaderFromJson(json);
}

@freezed
class ApartmentListBody with _$ApartmentListBody {
  const factory ApartmentListBody({
    required int numOfRows,
    required int pageNo,
    required int totalCount,
    required List<ApartmentItem> items,
  }) = _ApartmentListBody;

  factory ApartmentListBody.fromJson(Map<String, dynamic> json) =>
      _$ApartmentListBodyFromJson(json);
}

@freezed
class ApartmentItem with _$ApartmentItem {
  const factory ApartmentItem({
    @JsonKey(name: 'PAN_ID') String? panId,                    // 공고번호
    @JsonKey(name: 'PAN_NM') String? panNm,                    // 주택명
    @JsonKey(name: 'PBLANC_NO') String? pblancNo,              // 공고번호
    @JsonKey(name: 'HOUSE_MANAGE_NO') String? houseManageNo,  // 주택관리번호
    @JsonKey(name: 'HOUSE_NM') String? houseNm,                // 주택명
    @JsonKey(name: 'HOUSE_SECD') String? houseSecd,            // 주택구분코드
    @JsonKey(name: 'HOUSE_SECD_NM') String? houseSecdNm,       // 주택구분명
    @JsonKey(name: 'HOUSE_DTL_SECD') String? houseDtlSecd,     // 주택상세구분코드
    @JsonKey(name: 'HOUSE_DTL_SECD_NM') String? houseDtlSecdNm, // 주택상세구분명
    @JsonKey(name: 'SUBSCRPT_AREA_CODE') String? subscrptAreaCode, // 공급지역코드
    @JsonKey(name: 'SUBSCRPT_AREA_CODE_NM') String? subscrptAreaCodeNm, // 공급지역명
    @JsonKey(name: 'PRZWNER_PRESNATN_DE') String? przwnerPresnatnDe, // 당첨자발표일
    @JsonKey(name: 'RCEPT_BGNDE') String? rceptBgnde,          // 청약접수시작일
    @JsonKey(name: 'RCEPT_ENDDE') String? rceptEndde,          // 청약접수종료일
    @JsonKey(name: 'SPSPLY_RCEPT_BGNDE') String? spsplyRceptBgnde, // 특별공급접수시작일
    @JsonKey(name: 'SPSPLY_RCEPT_ENDDE') String? spsplyRceptEndde, // 특별공급접수종료일
    @JsonKey(name: 'GNRL_RCEPT_BGNDE') String? gnrlRceptBgnde, // 일반공급접수시작일
    @JsonKey(name: 'GNRL_RCEPT_ENDDE') String? gnrlRceptEndde, // 일반공급접수종료일
    @JsonKey(name: 'TOT_SUPLY_HSHLDCO') String? totSuplyHshldco, // 공급세대수
    @JsonKey(name: 'SPECLT_RDN_EARTH_AT') String? specltRdnEarthAt, // 지역여부
    @JsonKey(name: 'MDAT_TRGET_AREA_SECD') String? mdatTrgetAreaSecd, // 분양지역구분
    @JsonKey(name: 'SUBSCRPT_RCEPT_MANNER') String? subscrptRceptManner, // 접수방식
  }) = _ApartmentItem;

  factory ApartmentItem.fromJson(Map<String, dynamic> json) =>
      _$ApartmentItemFromJson(json);
}

/// APT 분양정보 상세 응답
@freezed
class ApartmentDetailResponse with _$ApartmentDetailResponse {
  const factory ApartmentDetailResponse({
    required ResponseHeader header,
    required ApartmentDetailBody body,
  }) = _ApartmentDetailResponse;

  factory ApartmentDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$ApartmentDetailResponseFromJson(json);
}

@freezed
class ApartmentDetailBody with _$ApartmentDetailBody {
  const factory ApartmentDetailBody({
    required ApartmentDetailItem item,
  }) = _ApartmentDetailBody;

  factory ApartmentDetailBody.fromJson(Map<String, dynamic> json) =>
      _$ApartmentDetailBodyFromJson(json);
}

@freezed
class ApartmentDetailItem with _$ApartmentDetailItem {
  const factory ApartmentDetailItem({
    @JsonKey(name: 'PBLANC_NO') String? pblancNo,
    @JsonKey(name: 'HOUSE_NM') String? houseNm,
    @JsonKey(name: 'HSSPLY_ADRES') String? hssplyAdres,         // 공급위치
    @JsonKey(name: 'TOT_SUPLY_HSHLDCO') String? totSuplyHshldco,
    @JsonKey(name: 'RCRIT_PBLANC_DE') String? rcritPblancDe,    // 모집공고일
    @JsonKey(name: 'SUBSCRPT_RCEPT_BGNDE') String? subscrptRceptBgnde,
    @JsonKey(name: 'SUBSCRPT_RCEPT_ENDDE') String? subscrptRceptEndde,
    @JsonKey(name: 'PRZWNER_PRESNATN_DE') String? przwnerPresnatnDe,
    @JsonKey(name: 'CNTRCT_CNCLS_BGNDE') String? cntrctCnclsBgnde, // 계약시작일
    @JsonKey(name: 'CNTRCT_CNCLS_ENDDE') String? cntrctCnclsEndde, // 계약종료일
    @JsonKey(name: 'MVNIN_PREARNGE_YM') String? mvninPrearngeYm, // 입주예정월
    @JsonKey(name: 'BSNS_MBY_NM') String? bsnsMbyNm,             // 사업주체명
    @JsonKey(name: 'MDHS_TELNO') String? mdhsTelno,              // 문의처
    @JsonKey(name: 'HMPG_ADRES') String? hmpgAdres,              // 홈페이지
  }) = _ApartmentDetailItem;

  factory ApartmentDetailItem.fromJson(Map<String, dynamic> json) =>
      _$ApartmentDetailItemFromJson(json);
}

/// 주택형별 상세 응답
@freezed
class ApartmentTypeDetailResponse with _$ApartmentTypeDetailResponse {
  const factory ApartmentTypeDetailResponse({
    required ResponseHeader header,
    required ApartmentTypeDetailBody body,
  }) = _ApartmentTypeDetailResponse;

  factory ApartmentTypeDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$ApartmentTypeDetailResponseFromJson(json);
}

@freezed
class ApartmentTypeDetailBody with _$ApartmentTypeDetailBody {
  const factory ApartmentTypeDetailBody({
    required List<ApartmentTypeItem> items,
  }) = _ApartmentTypeDetailBody;

  factory ApartmentTypeDetailBody.fromJson(Map<String, dynamic> json) =>
      _$ApartmentTypeDetailBodyFromJson(json);
}

@freezed
class ApartmentTypeItem with _$ApartmentTypeItem {
  const factory ApartmentTypeItem({
    @JsonKey(name: 'PBLANC_NO') String? pblancNo,
    @JsonKey(name: 'HOUSE_TY') String? houseTy,                 // 주택형
    @JsonKey(name: 'SUPLY_AR') String? suplyAr,                 // 공급면적
    @JsonKey(name: 'SUPLY_HSHLDCO') String? suplyHshldco,       // 공급세대수
    @JsonKey(name: 'SPSPLY_HSHLDCO') String? spsplyHshldco,     // 특별공급세대수
    @JsonKey(name: 'MDAT_TRGET_AREA_SECD_NM') String? mdatTrgetAreaSecdNm, // 지역
    @JsonKey(name: 'LTTOT_TOP_AMOUNT') String? lttotTopAmount,  // 분양최고가
  }) = _ApartmentTypeItem;

  factory ApartmentTypeItem.fromJson(Map<String, dynamic> json) =>
      _$ApartmentTypeItemFromJson(json);
}

/// 오피스텔 목록 응답
@freezed
class OfficetelListResponse with _$OfficetelListResponse {
  const factory OfficetelListResponse({
    required ResponseHeader header,
    required ApartmentListBody body,
  }) = _OfficetelListResponse;

  factory OfficetelListResponse.fromJson(Map<String, dynamic> json) =>
      _$OfficetelListResponseFromJson(json);
}

/// 잔여세대 목록 응답
@freezed
class RemainingApartmentListResponse with _$RemainingApartmentListResponse {
  const factory RemainingApartmentListResponse({
    required ResponseHeader header,
    required ApartmentListBody body,
  }) = _RemainingApartmentListResponse;

  factory RemainingApartmentListResponse.fromJson(Map<String, dynamic> json) =>
      _$RemainingApartmentListResponseFromJson(json);
}