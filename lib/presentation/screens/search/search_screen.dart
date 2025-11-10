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
