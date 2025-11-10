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
