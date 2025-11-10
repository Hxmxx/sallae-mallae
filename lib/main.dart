import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/config/env_config.dart';
import 'core/utils/logger.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 환경 변수 로드
  await EnvConfig.load();
  
  logger.i('🚀 앱 시작');
  
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}
