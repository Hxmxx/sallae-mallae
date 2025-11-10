#!/bin/bash

# LH 청약 도우미 (살래말래) 프로젝트 구조 및 파일 생성 스크립트
# 사용법: ./setup_project_structure.sh

echo "🚀 LH 청약 도우미 프로젝트 구조 생성 시작..."

# 프로젝트 루트 확인
if [ ! -f "pubspec.yaml" ]; then
    echo "❌ Error: pubspec.yaml 파일이 없습니다. Flutter 프로젝트 루트에서 실행해주세요."
    exit 1
fi

echo "📁 디렉토리 생성 중..."

# lib/core
mkdir -p lib/core/constants
mkdir -p lib/core/config
mkdir -p lib/core/utils
mkdir -p lib/core/errors
mkdir -p lib/core/router

# lib/data
mkdir -p lib/data/models/apartment
mkdir -p lib/data/models/schedule
mkdir -p lib/data/models/subscription
mkdir -p lib/data/models/favorite
mkdir -p lib/data/datasources/local/database/tables
mkdir -p lib/data/datasources/remote/api
mkdir -p lib/data/datasources/remote/firebase
mkdir -p lib/data/datasources/mock
mkdir -p lib/data/repositories

# lib/domain
mkdir -p lib/domain/entities
mkdir -p lib/domain/usecases/apartment
mkdir -p lib/domain/usecases/schedule
mkdir -p lib/domain/usecases/subscription
mkdir -p lib/domain/usecases/favorite

# lib/presentation
mkdir -p lib/presentation/common/widgets
mkdir -p lib/presentation/common/dialogs
mkdir -p lib/presentation/providers
mkdir -p lib/presentation/screens/splash
mkdir -p lib/presentation/screens/home/widgets
mkdir -p lib/presentation/screens/calendar/widgets
mkdir -p lib/presentation/screens/calculator/widgets
mkdir -p lib/presentation/screens/search/widgets
mkdir -p lib/presentation/screens/main_navigation/widgets

# lib/services
mkdir -p lib/services/notification
mkdir -p lib/services/analytics
mkdir -p lib/services/calculator

# test
mkdir -p test/unit/services
mkdir -p test/unit/usecases
mkdir -p test/widget
mkdir -p test/integration

# assets
mkdir -p assets/images/onboarding
mkdir -p assets/icons
mkdir -p assets/fonts/Pretendard

echo "✅ 디렉토리 생성 완료!"

echo ""
echo "📝 설정 파일 생성 중..."

# ===========================================
# 루트 설정 파일
# ===========================================

# .env.example
cat > .env.example << 'EOF'
# 공공데이터 포털 API 키
PUBLIC_DATA_API_KEY=your_api_key_here

# Firebase API 키 (선택)
FIREBASE_API_KEY=your_firebase_key_here
EOF

# .env
cat > .env << 'EOF'
# 공공데이터 포털 API 키
PUBLIC_DATA_API_KEY=

# Firebase API 키 (선택)
FIREBASE_API_KEY=
EOF

# README.md
cat > README.md << 'EOF'
# 살래말래 (LH 청약 도우미)

LH 청약 절차를 간소화하고 청약 준비를 효율화하는 모바일 애플리케이션입니다.

## 주요 기능

- 📅 청약 일정 캘린더
- 🧮 청약 가점 자동 계산
- 🏢 분양 단지 검색 및 비교
- ⭐ 관심 단지 즐겨찾기

## 환경 설정

### 1. 패키지 설치
```bash
flutter pub get
```

### 2. API 키 설정
`.env` 파일에 공공데이터 포털 API 키를 입력하세요:
```
PUBLIC_DATA_API_KEY=여기에_키_입력
```

### 3. Firebase 설정 (선택)
1. Firebase Console에서 iOS 앱 등록
2. `GoogleService-Info.plist` 다운로드
3. `ios/Runner/` 폴더에 복사

### 4. 코드 생성
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## 실행

```bash
flutter run
```

## 테스트

```bash
# 단위 테스트
flutter test

# 위젯 테스트
flutter test test/widget

# 통합 테스트
flutter test test/integration
```

## 프로젝트 구조

```
lib/
├── core/          # 공통 기능
├── data/          # 데이터 계층
├── domain/        # 비즈니스 로직
├── presentation/  # UI 계층
└── services/      # 서비스
```

## 기술 스택

- **Framework**: Flutter
- **상태관리**: Riverpod
- **로컬 DB**: Drift (SQLite)
- **네트워크**: Dio + Retrofit
- **백엔드**: Firebase (Firestore, FCM, Analytics)

## 개발 정보

- **개발 기간**: 2025.11.03 ~ 2025.12.01
- **플랫폼**: iOS
- **GitHub**: https://github.com/Hxmxx/sallae-mallae.git
- **Notion**: https://haminni-dev.notion.site/2a029e611a0f8040a52cebb4273ca5ea
EOF

# CHANGELOG.md
cat > CHANGELOG.md << 'EOF'
# Changelog

모든 주목할 만한 변경 사항은 이 파일에 기록됩니다.

## [Unreleased]

### Sprint 1 (2025.11.03 - 2025.11.09)
- 프로젝트 초기 설정
- Firebase 연동
- 공공데이터 API 연동
- 기본 UI 프레임워크 구축

## [0.1.0] - 2025-11-03

### Added
- 프로젝트 초기 생성
EOF

echo "✅ 설정 파일 생성 완료!"

echo ""
echo "📝 Core 파일 생성 중..."

# ===========================================
# lib/main.dart
# ===========================================

cat > lib/main.dart << 'EOF'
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
EOF

# ===========================================
# lib/app.dart
# ===========================================

cat > lib/app.dart << 'EOF'
import 'package:flutter/material.dart';
import 'core/constants/app_colors.dart';
import 'core/constants/app_text_styles.dart';
import 'presentation/screens/main_navigation/main_navigation_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '살래말래',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          secondary: AppColors.secondary,
        ),
        textTheme: const TextTheme(
          displayLarge: AppTextStyles.h1,
          displayMedium: AppTextStyles.h2,
          displaySmall: AppTextStyles.h3,
          bodyLarge: AppTextStyles.bodyLarge,
          bodyMedium: AppTextStyles.bodyMedium,
          bodySmall: AppTextStyles.bodySmall,
        ),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}
EOF

# ===========================================
# lib/core/constants/
# ===========================================

cat > lib/core/constants/app_colors.dart << 'EOF'
import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  
  // Primary Colors
  static const Color primary = Color(0xFF0066FF);
  static const Color secondary = Color(0xFF00C896);
  
  // Background Colors
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Color(0xFFFFFFFF);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF212529);
  static const Color textSecondary = Color(0xFF6C757D);
  
  // Accent Colors
  static const Color accent = Color(0xFFFF6B6B);
  static const Color success = Color(0xFF51CF66);
  static const Color warning = Color(0xFFFFD43B);
  static const Color error = Color(0xFFFF6B6B);
  
  // Grayscale
  static const Color gray50 = Color(0xFFF8F9FA);
  static const Color gray100 = Color(0xFFE9ECEF);
  static const Color gray200 = Color(0xFFDEE2E6);
  static const Color gray300 = Color(0xFFCED4DA);
  static const Color gray400 = Color(0xFFADB5BD);
  static const Color gray500 = Color(0xFF6C757D);
  static const Color gray600 = Color(0xFF495057);
  static const Color gray700 = Color(0xFF343A40);
  static const Color gray800 = Color(0xFF212529);
  static const Color gray900 = Color(0xFF16191C);
}
EOF

cat > lib/core/constants/app_text_styles.dart << 'EOF'
import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();
  
  // Heading
  static const TextStyle h1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    height: 1.3,
  );
  
  static const TextStyle h2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    height: 1.3,
  );
  
  static const TextStyle h3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );
  
  // Body
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
    height: 1.5,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
    height: 1.5,
  );
  
  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
    height: 1.5,
  );
  
  // Caption
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w300,
    color: AppColors.textSecondary,
    height: 1.4,
  );
}
EOF

cat > lib/core/constants/app_sizes.dart << 'EOF'
class AppSizes {
  AppSizes._();
  
  // Padding
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;
  
  // Border Radius
  static const double radiusS = 4.0;
  static const double radiusM = 8.0;
  static const double radiusL = 12.0;
  static const double radiusXL = 16.0;
  
  // Icon Size
  static const double iconS = 16.0;
  static const double iconM = 24.0;
  static const double iconL = 32.0;
  
  // Button Height
  static const double buttonHeightS = 36.0;
  static const double buttonHeightM = 48.0;
  static const double buttonHeightL = 56.0;
}
EOF

cat > lib/core/constants/route_paths.dart << 'EOF'
class RoutePaths {
  RoutePaths._();
  
  static const String splash = '/';
  static const String home = '/home';
  static const String calendar = '/calendar';
  static const String scheduleDetail = '/schedule-detail';
  static const String calculator = '/calculator';
  static const String calculatorResult = '/calculator/result';
  static const String calculatorHistory = '/calculator/history';
  static const String search = '/search';
  static const String apartmentDetail = '/apartment-detail';
  static const String compare = '/compare';
}
EOF

# ===========================================
# lib/core/config/
# ===========================================

cat > lib/core/config/env_config.dart << 'EOF'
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
  
  static String get firebaseApiKey {
    return dotenv.env['FIREBASE_API_KEY'] ?? '';
  }
}
EOF

# ===========================================
# lib/core/utils/
# ===========================================

cat > lib/core/utils/logger.dart << 'EOF'
import 'package:logger/logger.dart';

final logger = Logger(
  printer: PrettyPrinter(
    methodCount: 2,
    errorMethodCount: 8,
    lineLength: 120,
    colors: true,
    printEmojis: true,
    printTime: true,
  ),
);
EOF

cat > lib/core/utils/date_formatter.dart << 'EOF'
import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();
  
  static String format(DateTime date, {String pattern = 'yyyy-MM-dd'}) {
    return DateFormat(pattern, 'ko_KR').format(date);
  }
  
  static String formatKorean(DateTime date) {
    return DateFormat('yyyy년 MM월 dd일', 'ko_KR').format(date);
  }
  
  static String formatTime(DateTime date) {
    return DateFormat('HH:mm', 'ko_KR').format(date);
  }
  
  static String formatDateTime(DateTime date) {
    return DateFormat('yyyy-MM-dd HH:mm', 'ko_KR').format(date);
  }
  
  static String formatRelative(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()}년 전';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()}개월 전';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}일 전';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}시간 전';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}분 전';
    } else {
      return '방금 전';
    }
  }
}
EOF

cat > lib/core/utils/validators.dart << 'EOF'
class Validators {
  Validators._();
  
  static String? validateNotEmpty(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? '값'}을(를) 입력해주세요';
    }
    return null;
  }
  
  static String? validateNumber(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? '숫자'}를 입력해주세요';
    }
    
    if (int.tryParse(value) == null) {
      return '올바른 숫자를 입력해주세요';
    }
    
    return null;
  }
  
  static String? validateRange(
    String? value, {
    required int min,
    required int max,
    String? fieldName,
  }) {
    final numberError = validateNumber(value, fieldName: fieldName);
    if (numberError != null) return numberError;
    
    final number = int.parse(value!);
    if (number < min || number > max) {
      return '$min ~ $max 사이의 값을 입력해주세요';
    }
    
    return null;
  }
}
EOF

cat > lib/core/utils/extensions.dart << 'EOF'
extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
  
  bool get isNotNullOrEmpty => isNotEmpty;
}

extension DateTimeExtension on DateTime {
  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
  
  DateTime get startOfDay {
    return DateTime(year, month, day);
  }
  
  DateTime get endOfDay {
    return DateTime(year, month, day, 23, 59, 59);
  }
}
EOF

# ===========================================
# lib/core/errors/
# ===========================================

cat > lib/core/errors/exceptions.dart << 'EOF'
class ServerException implements Exception {
  final String message;
  const ServerException(this.message);
  
  @override
  String toString() => 'ServerException: $message';
}

class CacheException implements Exception {
  final String message;
  const CacheException(this.message);
  
  @override
  String toString() => 'CacheException: $message';
}

class NetworkException implements Exception {
  final String message;
  const NetworkException(this.message);
  
  @override
  String toString() => 'NetworkException: $message';
}
EOF

cat > lib/core/errors/failures.dart << 'EOF'
abstract class Failure {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}
EOF

echo "✅ Core 파일 생성 완료!"

echo ""
echo "📝 Presentation 기본 파일 생성 중..."

# ===========================================
# lib/presentation/screens/
# ===========================================

cat > lib/presentation/screens/main_navigation/main_navigation_screen.dart << 'EOF'
import 'package:flutter/material.dart';
import '../home/home_screen.dart';
import '../calendar/calendar_screen.dart';
import '../calculator/calculator_screen.dart';
import '../search/search_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    CalendarScreen(),
    CalculatorScreen(),
    SearchScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: '홈',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today),
            label: '캘린더',
          ),
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate),
            label: '가점계산',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: '검색',
          ),
        ],
      ),
    );
  }
}
EOF

cat > lib/presentation/screens/home/home_screen.dart << 'EOF'
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('살래말래'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '홈 화면',
              style: AppTextStyles.h1,
            ),
            const SizedBox(height: 16),
            Text(
              'LH 청약 도우미',
              style: AppTextStyles.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
EOF

cat > lib/presentation/screens/calendar/calendar_screen.dart << 'EOF'
import 'package:flutter/material.dart';
import '../../../core/constants/app_text_styles.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('청약 일정'),
      ),
      body: Center(
        child: Text(
          '캘린더 화면',
          style: AppTextStyles.h2,
        ),
      ),
    );
  }
}
EOF

cat > lib/presentation/screens/calculator/calculator_screen.dart << 'EOF'
import 'package:flutter/material.dart';
import '../../../core/constants/app_text_styles.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('가점 계산'),
      ),
      body: Center(
        child: Text(
          '가점 계산기 화면',
          style: AppTextStyles.h2,
        ),
      ),
    );
  }
}
EOF

cat > lib/presentation/screens/search/search_screen.dart << 'EOF'
import 'package:flutter/material.dart';
import '../../../core/constants/app_text_styles.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('단지 검색'),
      ),
      body: Center(
        child: Text(
          '검색 화면',
          style: AppTextStyles.h2,
        ),
      ),
    );
  }
}
EOF

# ===========================================
# lib/presentation/common/widgets/
# ===========================================

cat > lib/presentation/common/widgets/loading_overlay.dart << 'EOF'
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class LoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final Widget child;
  final String? message;

  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Container(
            color: Colors.black54,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(
                    color: AppColors.primary,
                  ),
                  if (message != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      message!,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}
EOF

cat > lib/presentation/common/widgets/primary_button.dart << 'EOF'
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;

  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      height: AppSizes.buttonHeightM,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusM),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(text),
      ),
    );
  }
}
EOF

cat > lib/presentation/common/widgets/error_view.dart << 'EOF'
import 'package:flutter/material.dart';
import '../../../core/constants/app_text_styles.dart';

class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ErrorView({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onRetry,
                child: const Text('다시 시도'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
EOF

cat > lib/presentation/common/widgets/empty_state.dart << 'EOF'
import 'package:flutter/material.dart';
import '../../../core/constants/app_text_styles.dart';

class EmptyState extends StatelessWidget {
  final String message;
  final IconData icon;

  const EmptyState({
    super.key,
    required this.message,
    this.icon = Icons.inbox_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 64,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: AppTextStyles.bodyMedium.copyWith(
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
EOF

echo "✅ Presentation 파일 생성 완료!"

echo ""
echo "📝 Data Layer 기본 파일 생성 중..."

# ===========================================
# lib/data/datasources/mock/
# ===========================================

cat > lib/data/datasources/mock/mock_data.dart << 'EOF'
/// 개발 및 테스트용 Mock 데이터
class MockData {
  static const List<Map<String, dynamic>> apartments = [
    {
      'id': '1',
      'name': '행복주택 A단지',
      'location': '서울시 강남구',
      'totalUnits': 500,
      'startDate': '2025-11-15',
    },
    {
      'id': '2',
      'name': '행복주택 B단지',
      'location': '서울시 송파구',
      'totalUnits': 300,
      'startDate': '2025-11-20',
    },
  ];
  
  static const List<Map<String, dynamic>> schedules = [
    {
      'id': '1',
      'apartmentName': '행복주택 A단지',
      'scheduleType': '청약 접수',
      'startDate': '2025-11-15',
      'endDate': '2025-11-17',
    },
    {
      'id': '2',
      'apartmentName': '행복주택 B단지',
      'scheduleType': '당첨자 발표',
      'startDate': '2025-11-25',
      'endDate': '2025-11-25',
    },
  ];
}
EOF

echo "✅ Data Layer 파일 생성 완료!"

echo ""
echo "📝 Services 파일 생성 중..."

# ===========================================
# lib/services/
# ===========================================

cat > lib/services/notification/notification_permission_service.dart << 'EOF'
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/utils/logger.dart';

class NotificationPermissionService {
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  /// 알림 권한 요청
  Future<bool> requestPermission() async {
    try {
      // iOS 로컬 알림 권한
      final iosSettings = await _localNotifications
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          );

      logger.i('알림 권한 요청 결과: $iosSettings');
      return iosSettings ?? false;
    } catch (e) {
      logger.e('알림 권한 요청 실패: $e');
      return false;
    }
  }

  /// 권한 상태 확인
  Future<bool> isPermissionGranted() async {
    final status = await Permission.notification.status;
    return status.isGranted;
  }

  /// 설정 화면으로 이동
  Future<void> openSettings() async {
    await openAppSettings();
  }
}
EOF

cat > lib/services/calculator/score_calculator_service.dart << 'EOF'
import '../../core/utils/logger.dart';

class ScoreCalculatorService {
  /// 청약 가점 계산
  /// 
  /// [homelessMonths]: 무주택 기간 (개월)
  /// [dependents]: 부양가족 수
  /// [savingsMonths]: 청약통장 가입 기간 (개월)
  int calculateScore({
    required int homelessMonths,
    required int dependents,
    required int savingsMonths,
  }) {
    logger.d('가점 계산 시작: 무주택=$homelessMonths개월, 부양가족=$dependents명, 통장=$savingsMonths개월');
    
    final homelessScore = _calculateHomelessScore(homelessMonths);
    final dependentsScore = _calculateDependentsScore(dependents);
    final savingsScore = _calculateSavingsScore(savingsMonths);
    
    final totalScore = homelessScore + dependentsScore + savingsScore;
    
    logger.i('계산 결과: 무주택=${homelessScore}점, 부양가족=${dependentsScore}점, 통장=${savingsScore}점, 총점=$totalScore점');
    
    return totalScore;
  }
  
  /// 무주택 기간 점수 (최대 32점)
  int _calculateHomelessScore(int months) {
    final years = months ~/ 12;
    
    if (years >= 15) return 32;
    if (years >= 14) return 30;
    if (years >= 13) return 28;
    if (years >= 12) return 26;
    if (years >= 11) return 24;
    if (years >= 10) return 22;
    if (years >= 9) return 20;
    if (years >= 8) return 18;
    if (years >= 7) return 16;
    if (years >= 6) return 14;
    if (years >= 5) return 12;
    if (years >= 4) return 10;
    if (years >= 3) return 8;
    if (years >= 2) return 6;
    if (years >= 1) return 4;
    return 2;
  }
  
  /// 부양가족 수 점수 (최대 35점)
  int _calculateDependentsScore(int count) {
    if (count >= 6) return 35;
    if (count == 5) return 30;
    if (count == 4) return 25;
    if (count == 3) return 20;
    if (count == 2) return 15;
    if (count == 1) return 10;
    return 5;
  }
  
  /// 청약통장 가입기간 점수 (최대 17점)
  int _calculateSavingsScore(int months) {
    final years = months ~/ 12;
    
    if (years >= 15) return 17;
    if (years >= 14) return 16;
    if (years >= 13) return 15;
    if (years >= 12) return 14;
    if (years >= 11) return 13;
    if (years >= 10) return 12;
    if (years >= 9) return 11;
    if (years >= 8) return 10;
    if (years >= 7) return 9;
    if (years >= 6) return 8;
    if (years >= 5) return 7;
    if (years >= 4) return 6;
    if (years >= 3) return 5;
    if (years >= 2) return 4;
    if (years >= 1) return 3;
    return 2;
  }
  
  /// 가점 상세 분석
  Map<String, dynamic> getScoreBreakdown({
    required int homelessMonths,
    required int dependents,
    required int savingsMonths,
  }) {
    final homelessScore = _calculateHomelessScore(homelessMonths);
    final dependentsScore = _calculateDependentsScore(dependents);
    final savingsScore = _calculateSavingsScore(savingsMonths);
    final totalScore = homelessScore + dependentsScore + savingsScore;
    
    return {
      'homeless': {
        'score': homelessScore,
        'maxScore': 32,
        'months': homelessMonths,
      },
      'dependents': {
        'score': dependentsScore,
        'maxScore': 35,
        'count': dependents,
      },
      'savings': {
        'score': savingsScore,
        'maxScore': 17,
        'months': savingsMonths,
      },
      'total': {
        'score': totalScore,
        'maxScore': 84,
      },
    };
  }
}
EOF

echo "✅ Services 파일 생성 완료!"

echo ""
echo "📝 Test 파일 생성 중..."

# ===========================================
# test/
# ===========================================

cat > test/unit/services/score_calculator_test.dart << 'EOF'
import 'package:flutter_test/flutter_test.dart';
// import 'package:salle_malle/services/calculator/score_calculator_service.dart';

void main() {
  group('ScoreCalculatorService', () {
    // late ScoreCalculatorService service;
    
    // setUp(() {
    //   service = ScoreCalculatorService();
    // });
    
    test('기본 가점 계산 테스트', () {
      // TODO: 테스트 구현
      expect(true, true);
    });
    
    test('최대 점수 테스트', () {
      // TODO: 테스트 구현
      expect(true, true);
    });
  });
}
EOF

cat > test/widget/calculator_screen_test.dart << 'EOF'
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// import 'package:salle_malle/presentation/screens/calculator/calculator_screen.dart';

void main() {
  testWidgets('계산기 화면 렌더링 테스트', (WidgetTester tester) async {
    // TODO: 위젯 테스트 구현
    expect(true, true);
  });
}
EOF

echo "✅ Test 파일 생성 완료!"

echo ""
echo "🎉 프로젝트 구조 및 파일 생성 완료!"
echo ""
echo "📊 생성된 파일 요약:"
echo "  - 설정 파일: 4개 (.env, .env.example, README.md, CHANGELOG.md)"
echo "  - Core 파일: 11개"
echo "  - Presentation 파일: 8개"
echo "  - Data 파일: 1개"
echo "  - Services 파일: 2개"
echo "  - Test 파일: 2개"
echo "  - 총: 28개 + 디렉토리 구조"
echo ""
echo "📋 다음 단계:"
echo ""
echo "1️⃣  .env 파일에 API 키 입력"
echo "    nano .env"
echo "    PUBLIC_DATA_API_KEY=여기에_실제_키_입력"
echo ""
echo "2️⃣  pubspec.yaml에 패키지 추가"
echo "    (이전에 제공한 패키지 목록 참고)"
echo ""
echo "3️⃣  패키지 설치"
echo "    flutter pub get"
echo ""
echo "4️⃣  앱 실행 테스트"
echo "    flutter run"
echo ""
echo "5️⃣  Git 커밋"
echo "    git add ."
echo "    git commit -m \"chore: 프로젝트 초기 구조 및 기본 파일 생성\""
echo "    git push"
echo ""
echo "🔥 Happy Coding!"
echo ""