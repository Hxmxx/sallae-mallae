import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../models/apartment/apartment_response.dart';

part 'public_data_api.g.dart';

/// 한국부동산원 청약홈 API
/// 
/// 기술문서: https://www.reb.or.kr/reb/na/ntt/selectNttInfo.do?mi=10251&bbsId=1268&nttSn=79889
@RestApi()
abstract class PublicDataApi {
  factory PublicDataApi(Dio dio, {String? baseUrl}) = _PublicDataApi;

  /// APT 분양정보 목록 조회
  /// 
  /// [serviceKey]: 공공데이터 포털 API 인증키 (필수)
  /// [numOfRows]: 한 페이지 결과 수 (기본값: 10, 최대: 100)
  /// [pageNo]: 페이지 번호 (기본값: 1)
  /// [sidoCode]: 시도 코드 (예: 11 = 서울특별시)
  /// [subscriptAreaCode]: 공급지역 코드
  /// [houseManageNo]: 주택관리번호
  /// [pblancNo]: 공고번호
  @GET('/lhapplyHouseList/lhapplyHouseList')
  Future<ApartmentListResponse> getApartmentList({
    @Query('serviceKey') required String serviceKey,
    @Query('numOfRows') int numOfRows = 10,
    @Query('pageNo') int pageNo = 1,
    @Query('sidoCode') String? sidoCode,
    @Query('subscriptAreaCode') String? subscriptAreaCode,
    @Query('houseManageNo') String? houseManageNo,
    @Query('pblancNo') String? pblancNo,
  });

  /// APT 분양정보 상세 조회
  /// 
  /// [serviceKey]: API 인증키 (필수)
  /// [pblancNo]: 공고번호 (필수)
  @GET('/lhapplyHouseList/lhapplyHouseDetail')
  Future<ApartmentDetailResponse> getApartmentDetail({
    @Query('serviceKey') required String serviceKey,
    @Query('pblancNo') required String pblancNo,
  });

  /// APT 분양정보 주택형별 상세 조회
  /// 
  /// [serviceKey]: API 인증키 (필수)
  /// [pblancNo]: 공고번호 (필수)
  @GET('/lhapplyHouseList/lhapplyHouseDetailView')
  Future<ApartmentTypeDetailResponse> getApartmentTypeDetail({
    @Query('serviceKey') required String serviceKey,
    @Query('pblancNo') required String pblancNo,
  });

  /// 오피스텔/도시형/민간임대 분양정보 목록 조회
  /// 
  /// [serviceKey]: API 인증키 (필수)
  /// [numOfRows]: 한 페이지 결과 수
  /// [pageNo]: 페이지 번호
  /// [houseSecd]: 주택구분코드 (01: 오피스텔, 02: 도시형생활주택, 03: 민간임대, 05: 생활숙박시설)
  @GET('/lhapplyNptList/lhapplyNptList')
  Future<OfficetelListResponse> getOfficetelList({
    @Query('serviceKey') required String serviceKey,
    @Query('numOfRows') int numOfRows = 10,
    @Query('pageNo') int pageNo = 1,
    @Query('houseSecd') String? houseSecd,
    @Query('sidoCode') String? sidoCode,
  });

  /// APT 잔여세대 분양정보 목록 조회
  /// 
  /// [serviceKey]: API 인증키 (필수)
  /// [numOfRows]: 한 페이지 결과 수
  /// [pageNo]: 페이지 번호
  @GET('/lhapplyRmndrList/lhapplyRmndrList')
  Future<RemainingApartmentListResponse> getRemainingApartmentList({
    @Query('serviceKey') required String serviceKey,
    @Query('numOfRows') int numOfRows = 10,
    @Query('pageNo') int pageNo = 1,
    @Query('sidoCode') String? sidoCode,
  });
}