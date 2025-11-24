import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'search_view_model.dart';
import '../detail/detail_screen.dart';
import '../comparison/comparison_view_model.dart';
import '../comparison/comparison_screen.dart';
import '../../core/theme/theme.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(searchViewModelProvider);
    final viewModel = ref.read(searchViewModelProvider.notifier);
    final selectedNotices = ref.watch(comparisonViewModelProvider);
    final comparisonViewModel = ref.read(comparisonViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('분양 단지 검색'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: '단지명 또는 지역으로 검색하세요',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onChanged: (value) => viewModel.search(value),
            ),
          ),
          if (state.isLoading)
            const Expanded(child: Center(child: CircularProgressIndicator()))
          else if (state.error != null)
            Expanded(child: Center(child: Text(state.error!)))
          else if (state.results.isEmpty && state.query.isNotEmpty)
            const Expanded(child: Center(child: Text('검색 결과가 없습니다.')))
          else if (state.results.isEmpty && state.query.isEmpty)
             Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.search, size: 64, color: Colors.grey),
                    const SizedBox(height: 16),
                    const Text('관심있는 단지를 검색해보세요', style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 8),
                    Text('현재 로드된 데이터: ${state.totalLoadedCount}건', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    if (state.totalLoadedCount == 0)
                      TextButton.icon(
                        onPressed: () => viewModel.refresh(),
                        icon: const Icon(Icons.refresh),
                        label: const Text('데이터 다시 불러오기'),
                      ),
                  ],
                ),
              ),
            )
          else
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: state.results.length,
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final notice = state.results[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    leading: Checkbox(
                      value: comparisonViewModel.isSelected(notice),
                      onChanged: (value) {
                        if (value == true && selectedNotices.length >= 3 && !comparisonViewModel.isSelected(notice)) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('최대 3개까지 비교할 수 있습니다.')),
                          );
                          return;
                        }
                        comparisonViewModel.toggleSelection(notice);
                      },
                    ),
                    title: Text(
                      notice.houseName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(notice.supplyAddress, style: const TextStyle(fontSize: 12)),
                        const SizedBox(height: 2),
                        Text(
                          '모집공고일: ${notice.recruitmentDate}',
                          style: const TextStyle(fontSize: 12, color: AppTheme.primaryColor),
                        ),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(notice: notice),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
        ],
      ),
      floatingActionButton: selectedNotices.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ComparisonScreen(),
                  ),
                );
              },
              label: Text('비교하기 (${selectedNotices.length})'),
              icon: const Icon(Icons.compare_arrows),
              backgroundColor: AppTheme.primaryColor,
            )
          : null,
    );
  }
}
