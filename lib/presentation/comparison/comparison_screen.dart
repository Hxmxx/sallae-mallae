import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'comparison_view_model.dart';
import '../../core/theme/theme.dart';

class ComparisonScreen extends ConsumerWidget {
  const ComparisonScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedNotices = ref.watch(comparisonViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('단지 비교'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () {
              ref.read(comparisonViewModelProvider.notifier).clearSelection();
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: selectedNotices.isEmpty
          ? const Center(child: Text('비교할 단지가 없습니다.'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '기본 정보 비교',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text('구분')),
                        DataColumn(label: Text('단지명')),
                        DataColumn(label: Text('주소')),
                        DataColumn(label: Text('모집공고일')),
                      ],
                      rows: selectedNotices.map((notice) {
                        return DataRow(cells: [
                          const DataCell(Icon(Icons.home, color: AppTheme.primaryColor)),
                          DataCell(Text(notice.houseName)),
                          DataCell(Text(notice.supplyAddress)),
                          DataCell(Text(notice.recruitmentDate)),
                        ]);
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    '가격 비교 (예시)',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 300,
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 20, // Example max value
                        barTouchData: BarTouchData(enabled: false),
                        titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (double value, TitleMeta meta) {
                                if (value.toInt() < selectedNotices.length) {
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Text(
                                      selectedNotices[value.toInt()].houseName.length > 5
                                          ? '${selectedNotices[value.toInt()].houseName.substring(0, 5)}...'
                                          : selectedNotices[value.toInt()].houseName,
                                      style: const TextStyle(fontSize: 10),
                                    ),
                                  );
                                }
                                return const Text('');
                              },
                            ),
                          ),
                          leftTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        barGroups: selectedNotices.asMap().entries.map((entry) {
                          // Mock price data generation based on index for demo
                          // In real app, parse price from notice.supplyAmount if available
                          return BarChartGroupData(
                            x: entry.key,
                            barRods: [
                              BarChartRodData(
                                toY: (entry.key + 1) * 5.0, // Mock value
                                color: AppTheme.primaryColor,
                                width: 20,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
