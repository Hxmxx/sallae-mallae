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
