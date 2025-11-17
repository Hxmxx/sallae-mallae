import 'package:flutter/material.dart';
import 'core/config/env_config.dart';
import 'data/datasources/remote/api/dio_client.dart';
import 'data/datasources/remote/api/public_data_api.dart';

class ApiTestScreen extends StatefulWidget {
  const ApiTestScreen({super.key});

  @override
  State<ApiTestScreen> createState() => _ApiTestScreenState();
}

class _ApiTestScreenState extends State<ApiTestScreen> {
  String _result = '테스트 시작 전';
  bool _isLoading = false;

  Future<void> _testApi() async {
    setState(() {
      _isLoading = true;
      _result = 'API 호출 중...';
    });

    try {
      final dio = DioClient.create();
      final api = PublicDataApi(dio, baseUrl: EnvConfig.publicDataApiUrl);

      final response = await api.getApartmentList(
        serviceKey: EnvConfig.publicDataApiKey,
        numOfRows: 5,
        pageNo: 1,
      );

      if (response.header.resultCode == '00') {
        final items = response.body.items;
        final resultText = StringBuffer();
        resultText.writeln('✅ 성공! 총 ${response.body.totalCount}건');
        resultText.writeln('\n조회된 단지 목록:');
        
        for (var i = 0; i < items.length; i++) {
          final item = items[i];
          resultText.writeln('\n${i + 1}. ${item.houseNm}');
          resultText.writeln('   지역: ${item.subscrptAreaCodeNm}');
          resultText.writeln('   청약: ${item.rceptBgnde} ~ ${item.rceptEndde}');
        }

        setState(() {
          _result = resultText.toString();
        });
      } else {
        setState(() {
          _result = '❌ 실패: ${response.header.resultMsg}';
        });
      }
    } catch (e) {
      setState(() {
        _result = '❌ 에러 발생:\n$e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('API 테스트')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: _isLoading ? null : _testApi,
              child: _isLoading
                  ? const CircularProgressIndicator()
                  : const Text('API 호출 테스트'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Text(_result),
              ),
            ),
          ],
        ),
      ),
    );
  }
}