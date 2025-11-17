import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvConfig {
  static Future<void> load() async {
    await dotenv.load(fileName: '.env');
  }
  
  static String get publicDataApiKey {
    final key = dotenv.env['PUBLIC_DATA_API_KEY'];
    if (key == null || key.isEmpty) {
      throw Exception('PUBLIC_DATA_API_KEY가 설정되지 않았습니다. .env 파일을 확인하세요.');
    }
    return key;
  }

  static String get publicDataApiUrl {
    final url = dotenv.env['PUBLIC_DATA_BASE_URL'];
    if (url == null || url.isEmpty) {
      throw Exception('PUBLIC_DATA_BASE_URL가 설정되지 않았습니다. .env 파일을 확인하세요.');
    }
    return url;
  }
}
