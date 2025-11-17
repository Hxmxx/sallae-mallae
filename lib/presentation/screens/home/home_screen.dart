import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../services/analytics/firebase_analytics_service.dart';
import '../../../core/utils/logger.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // 화면 뷰 로깅
    FirebaseAnalyticsService.logScreenView(screenName: 'HomeScreen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('살래말래'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.paddingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 헤더
            Text(
              'LH 청약 도우미',
              style: AppTextStyles.h1,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Firebase 연결 테스트',
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            
            // Analytics 테스트 섹션
            Text(
              'Analytics 이벤트 테스트',
              style: AppTextStyles.h3,
            ),
            const SizedBox(height: 16),
            
            // 커스텀 이벤트 테스트
            _buildTestButton(
              context,
              '앱 열기 이벤트',
              () async {
                await FirebaseAnalyticsService.logAppOpen();
                if (mounted) {
                  _showSuccessSnackBar(context, '앱 열기 이벤트 전송 완료');
                }
              },
            ),
            
            _buildTestButton(
              context,
              '일정 조회 이벤트',
              () async {
                await FirebaseAnalyticsService.logScheduleView(
                  apartmentName: '테스트 단지',
                );
                if (mounted) {
                  _showSuccessSnackBar(context, '일정 조회 이벤트 전송 완료');
                }
              },
            ),
            
            _buildTestButton(
              context,
              '가점 계산 이벤트',
              () async {
                await FirebaseAnalyticsService.logScoreCalculation(
                  score: 85,
                  apartmentName: '테스트 단지',
                );
                if (mounted) {
                  _showSuccessSnackBar(context, '가점 계산 이벤트 전송 완료');
                }
              },
            ),
            
            _buildTestButton(
              context,
              '단지 검색 이벤트',
              () async {
                await FirebaseAnalyticsService.logApartmentSearch(
                  query: '테스트 검색',
                );
                if (mounted) {
                  _showSuccessSnackBar(context, '단지 검색 이벤트 전송 완료');
                }
              },
            ),
            
            _buildTestButton(
              context,
              '즐겨찾기 추가 이벤트',
              () async {
                await FirebaseAnalyticsService.logFavoriteAdd(
                  apartmentName: '테스트 단지',
                );
                if (mounted) {
                  _showSuccessSnackBar(context, '즐겨찾기 추가 이벤트 전송 완료');
                }
              },
            ),
            
            const SizedBox(height: 24),
            
            // 사용자 속성 테스트
            Text(
              '사용자 속성 테스트',
              style: AppTextStyles.h3,
            ),
            const SizedBox(height: 16),
            
            _buildTestButton(
              context,
              '사용자 ID 설정',
              () async {
                await FirebaseAnalyticsService.setUserId('test_user_123');
                if (mounted) {
                  _showSuccessSnackBar(context, '사용자 ID 설정 완료');
                }
              },
            ),
            
            _buildTestButton(
              context,
              '사용자 속성 설정',
              () async {
                await FirebaseAnalyticsService.setUserProperty(
                  name: 'user_type',
                  value: 'premium',
                );
                if (mounted) {
                  _showSuccessSnackBar(context, '사용자 속성 설정 완료');
                }
              },
            ),
            
            const SizedBox(height: 24),
            
            // 커스텀 이벤트 테스트
            Text(
              '커스텀 이벤트 테스트',
              style: AppTextStyles.h3,
            ),
            const SizedBox(height: 16),
            
            _buildTestButton(
              context,
              '커스텀 이벤트 전송',
              () async {
                await FirebaseAnalyticsService.logEvent(
                  name: 'custom_test_event',
                  parameters: {
                    'test_param_1': 'value1',
                    'test_param_2': 123,
                    'test_param_3': true,
                  },
                );
                if (mounted) {
                  _showSuccessSnackBar(context, '커스텀 이벤트 전송 완료');
                }
              },
            ),
            
            const SizedBox(height: 32),
            
            // 안내 메시지
            Container(
              padding: const EdgeInsets.all(AppSizes.paddingM),
              decoration: BoxDecoration(
                color: AppColors.gray100,
                borderRadius: BorderRadius.circular(AppSizes.radiusM),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '📊 Firebase Console 확인',
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '1. Firebase Console > Analytics > Events에서 이벤트 확인\n'
                    '2. 실시간 이벤트는 최대 24시간 후에 표시될 수 있습니다\n'
                    '3. DebugView를 사용하면 실시간으로 이벤트를 확인할 수 있습니다',
                    style: AppTextStyles.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestButton(
    BuildContext context,
    String label,
    Future<void> Function() onPressed,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.paddingS),
      child: ElevatedButton(
        onPressed: () async {
          try {
            await onPressed();
            logger.i('Analytics 테스트: $label');
          } catch (e) {
            logger.e('Analytics 테스트 실패: $e');
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('오류 발생: $e'),
                  backgroundColor: AppColors.error,
                ),
              );
            }
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
            vertical: AppSizes.paddingM,
            horizontal: AppSizes.paddingL,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusM),
          ),
        ),
        child: Text(label),
      ),
    );
  }

  void _showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
