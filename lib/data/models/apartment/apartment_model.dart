import 'package:freezed_annotation/freezed_annotation.dart';

part 'apartment_model.freezed.dart';
part 'apartment_model.g.dart';

/// 분양 단지 모델
@freezed
class ApartmentModel with _$ApartmentModel {
  const factory ApartmentModel({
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
  }) = _ApartmentModel;

  factory ApartmentModel.fromJson(Map<String, dynamic> json) =>
      _$ApartmentModelFromJson(json);
}

/// 분양 단지 상세 모델
@freezed
class ApartmentDetailModel with _$ApartmentDetailModel {
  const factory ApartmentDetailModel({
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
  }) = _ApartmentDetailModel;

  factory ApartmentDetailModel.fromJson(Map<String, dynamic> json) =>
      _$ApartmentDetailModelFromJson(json);
}

/// 주택형 모델
@freezed
class HouseTypeModel with _$HouseTypeModel {
  const factory HouseTypeModel({
    @JsonKey(name: 'PBLANC_NO') String? pblancNo,
    @JsonKey(name: 'HOUSE_TY') String? houseTy,                 // 주택형
    @JsonKey(name: 'SUPLY_AR') String? suplyAr,                 // 공급면적
    @JsonKey(name: 'SUPLY_HSHLDCO') String? suplyHshldco,       // 공급세대수
    @JsonKey(name: 'SPSPLY_HSHLDCO') String? spsplyHshldco,     // 특별공급세대수
    @JsonKey(name: 'MDAT_TRGET_AREA_SECD_NM') String? mdatTrgetAreaSecdNm,
    @JsonKey(name: 'LTTOT_TOP_AMOUNT') String? lttotTopAmount,  // 분양최고가
  }) = _HouseTypeModel;

  factory HouseTypeModel.fromJson(Map<String, dynamic> json) =>
      _$HouseTypeModelFromJson(json);
}