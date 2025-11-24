import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'calculator_view_model.dart';
import '../../core/theme/theme.dart';

class CalculatorScreen extends ConsumerWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(calculatorViewModelProvider);
    final viewModel = ref.read(calculatorViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('청약 가점 계산기'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildInputSection(
              title: '무주택 기간 (32점 만점)',
              value: state.homelessYears,
              items: List.generate(16, (index) {
                if (index == 0) return '1년 미만 (2점)';
                if (index == 15) return '15년 이상 (32점)';
                return '${index}년 이상 ~ ${index + 1}년 미만 (${2 + index * 2}점)';
              }),
              onChanged: (value) => viewModel.updateHomelessYears(value),
            ),
            const SizedBox(height: 16),
            _buildInputSection(
              title: '부양가족 수 (35점 만점)',
              value: state.dependentCount,
              items: List.generate(7, (index) {
                if (index == 0) return '0명 (5점)';
                if (index == 6) return '6명 이상 (35점)';
                return '$index명 (${5 + index * 5}점)';
              }),
              onChanged: (value) => viewModel.updateDependentCount(value),
            ),
            const SizedBox(height: 16),
            _buildInputSection(
              title: '청약통장 가입기간 (17점 만점)',
              value: state.accountYears,
              items: List.generate(16, (index) {
                if (index == 0) return '6개월 미만 (1점)';
                if (index == 1) return '6개월 ~ 1년 미만 (2점)';
                if (index == 15) return '15년 이상 (17점)';
                return '${index}년 이상 ~ ${index + 1}년 미만 (${index + 2}점)';
              }),
              onChanged: (value) => viewModel.updateAccountYears(value),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => viewModel.calculateAndSave(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                '가점 계산하기',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            if (state.totalScore != null) ...[
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.secondaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.secondaryColor),
                ),
                child: Column(
                  children: [
                    const Text(
                      '나의 청약 가점',
                      style: TextStyle(fontSize: 16, color: AppTheme.textDark),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${state.totalScore}점',
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 32),
            const Text(
              '계산 히스토리',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildHistoryList(state.history, viewModel),
          ],
        ),
      ),
    );
  }

  Widget _buildInputSection({
    required String title,
    required int value,
    required List<String> items,
    required Function(int) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              value: value,
              isExpanded: true,
              items: items.asMap().entries.map((entry) {
                return DropdownMenuItem<int>(
                  value: entry.key,
                  child: Text(entry.value),
                );
              }).toList(),
              onChanged: (newValue) {
                if (newValue != null) onChanged(newValue);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryList(List history, CalculatorViewModel viewModel) {
    if (history.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Text('계산 기록이 없습니다.'),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: history.length,
      itemBuilder: (context, index) {
        final item = history[index];
        return Dismissible(
          key: Key(item.id.toString()),
          direction: DismissDirection.endToStart,
          onDismissed: (_) => viewModel.deleteHistory(item.id),
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          child: Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(
                '${item.totalScore}점',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: AppTheme.primaryColor,
                ),
              ),
              subtitle: Text(
                '무주택 ${item.homelessYears}년 / 부양 ${item.dependentCount}명 / 통장 ${item.accountYears}년',
                style: const TextStyle(fontSize: 12),
              ),
              trailing: Text(
                DateFormat('yyyy.MM.dd HH:mm').format(item.createdAt),
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          ),
        );
      },
    );
  }
}
