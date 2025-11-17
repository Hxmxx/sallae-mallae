import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:sallae_mallae/core/network/dio_client.dart';
import 'package:sallae_mallae/data/datasources/remote/api/public_data_api.dart';
import 'package:sallae_mallae/core/config/env_config.dart';

void main() {
  late PublicDataApi api;

  setUpAll(() async {
    // 환경 변수 로드
    await EnvConfig.load();
    
    // API 인스턴스 생성
    final dio = DioClient.instance;
    api = PublicDataApi(dio, baseUrl: EnvConfig.publicDataApiUrl);
  });

  group('PublicDataApi 통합 테스트', () {
    test('API 키가 설정되어 있는지 확인', () {
      expect(EnvConfig.publicDataApiKey, isNotEmpty);
      expect(EnvConfig.publicDataApiKey.length, greaterThan(10));
    });

    test('분양정보 목록 조회 - 성공', () async {
      try {
        final response = await api.getApartmentList(
          serviceKey: EnvConfig.publicDataApiKey,
          numOfRows: 5,
          pageNo: 1,
        );

        print('📊 API 응답 확인:');
        print('Result Code: ${response.header.resultCode}');
        print('Result Message: ${response.header.resultMsg}');
        print('Total Count: ${response.body.totalCount}');
        print('Items Count: ${response.body.items.length}');

        expect(response.header.resultCode, equals('00'));
        expect(response.body.items, isNotEmpty);
        expect(response.body.items.length, lessThanOrEqualTo(5));

        // 첫 번째 아이템 확인
        final firstItem = response.body.items.first;
        print('\n🏢 첫 번째 단지 정보:');
        print('주택명: ${firstItem.houseNm}');
        print('공급지역: ${firstItem.subscrptAreaCodeNm}');
        print('공고번호: ${firstItem.pblancNo}');
        print('청약시작일: ${firstItem.rceptBgnde}');
        print('청약종료일: ${firstItem.rceptEndde}');

        expect(firstItem.pblancNo, isNotNull);
        expect(firstItem.houseNm, isNotNull);
      } catch (e) {
        print('❌ 테스트 실패: $e');
        fail('API 호출 실패: $e');
      }
    });

    test('분양정보 목록 조회 - 서울 지역 필터', () async {
      final response = await api.getApartmentList(
        serviceKey: EnvConfig.publicDataApiKey,
        numOfRows: 3,
        pageNo: 1,
        sidoCode: '11', // 서울
      );

      expect(response.header.resultCode, equals('00'));
      print('서울 지역 단지 수: ${response.body.items.length}');
    });

    test('분양정보 상세 조회', () async {
      // 먼저 목록에서 공고번호 가져오기
      final listResponse = await api.getApartmentList(
        serviceKey: EnvConfig.publicDataApiKey,
        numOfRows: 1,
        pageNo: 1,
      );

      if (listResponse.body.items.isNotEmpty) {
        final pblancNo = listResponse.body.items.first.pblancNo!;

        final detailResponse = await api.getApartmentDetail(
          serviceKey: EnvConfig.publicDataApiKey,
          pblancNo: pblancNo,
        );

        print('\n📋 상세 정보:');
        print('주택명: ${detailResponse.body.item.houseNm}');
        print('공급위치: ${detailResponse.body.item.hssplyAdres}');
        print('사업주체: ${detailResponse.body.item.bsnsMbyNm}');
        print('문의처: ${detailResponse.body.item.mdhsTelno}');

        expect(detailResponse.header.resultCode, equals('00'));
        expect(detailResponse.body.item.pblancNo, equals(pblancNo));
      }
    });

    test('에러 처리 - 잘못된 공고번호', () async {
      try {
        await api.getApartmentDetail(
          serviceKey: EnvConfig.publicDataApiKey,
          pblancNo: 'INVALID_NO_12345',
        );
        fail('예외가 발생해야 합니다');
      } on DioException catch (e) {
        print('✅ 예상된 에러 발생: ${e.message}');
        expect(e, isA<DioException>());
      }
    });

    test('페이징 테스트', () async {
      final page1 = await api.getApartmentList(
        serviceKey: EnvConfig.publicDataApiKey,
        numOfRows: 5,
        pageNo: 1,
      );

      final page2 = await api.getApartmentList(
        serviceKey: EnvConfig.publicDataApiKey,
        numOfRows: 5,
        pageNo: 2,
      );

      print('1페이지 아이템 수: ${page1.body.items.length}');
      print('2페이지 아이템 수: ${page2.body.items.length}');
      print('전체 개수: ${page1.body.totalCount}');

      // 다른 페이지는 다른 데이터를 가져와야 함
      if (page1.body.items.isNotEmpty && page2.body.items.isNotEmpty) {
        expect(
          page1.body.items.first.pblancNo,
          isNot(equals(page2.body.items.first.pblancNo)),
        );
      }
    });
  });

  group('응답 데이터 파싱 검증', () {
    test('날짜 포맷 파싱', () async {
      final response = await api.getApartmentList(
        serviceKey: EnvConfig.publicDataApiKey,
        numOfRows: 1,
        pageNo: 1,
      );

      if (response.body.items.isNotEmpty) {
        final item = response.body.items.first;
        
        print('\n📅 날짜 필드 검증:');
        print('청약시작일: ${item.rceptBgnde}');
        print('청약종료일: ${item.rceptEndde}');
        print('당첨자발표일: ${item.przwnerPresnatnDe}');

        // 날짜 형식 검증 (YYYYMMDD)
        if (item.rceptBgnde != null) {
          expect(item.rceptBgnde!.length, equals(8));
          expect(int.tryParse(item.rceptBgnde!), isNotNull);
        }
      }
    });

    test('숫자 필드 파싱', () async {
      final response = await api.getApartmentList(
        serviceKey: EnvConfig.publicDataApiKey,
        numOfRows: 1,
        pageNo: 1,
      );

      if (response.body.items.isNotEmpty) {
        final item = response.body.items.first;
        
        print('\n🔢 숫자 필드 검증:');
        print('공급세대수: ${item.totSuplyHshldco}');

        // String으로 저장되지만 숫자로 변환 가능해야 함
        if (item.totSuplyHshldco != null) {
          final count = int.tryParse(item.totSuplyHshldco!);
          expect(count, isNotNull);
          expect(count!, greaterThan(0));
        }
      }
    });

    test('Null 안전성 검증', () async {
      final response = await api.getApartmentList(
        serviceKey: EnvConfig.publicDataApiKey,
        numOfRows: 1,
        pageNo: 1,
      );

      if (response.body.items.isNotEmpty) {
        final item = response.body.items.first;
        
        // 필수 필드는 null이 아니어야 함
        expect(item.pblancNo, isNotNull);
        expect(item.houseNm, isNotNull);
        
        // 선택 필드는 null일 수 있음
        print('\n🔍 Optional 필드 확인:');
        print('홈페이지: ${item.subscrptAreaCodeNm ?? "없음"}');
      }
    });
  });
}