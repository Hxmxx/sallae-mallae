import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/model/subscription_notice_model.dart';
import 'detail_view_model.dart';
import '../../core/theme/theme.dart';

class DetailScreen extends ConsumerWidget {
  final SubscriptionNotice notice;

  const DetailScreen({super.key, required this.notice});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(detailViewModelProvider(notice));
    final viewModel = ref.read(detailViewModelProvider(notice).notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('단지 상세 정보'),
        actions: [
          IconButton(
            icon: Icon(
              state.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: state.isFavorite ? Colors.red : null,
            ),
            onPressed: () => viewModel.toggleFavorite(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              state.houseName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              state.supplyAddress,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            _buildInfoRow('공고번호', state.pblancNo),
            _buildInfoRow('주택관리번호', state.houseManageNo),
            _buildInfoRow('모집공고일', state.recruitmentDate),
            _buildInfoRow('당첨자발표일', state.winnerAnnouncementDate),
            _buildInfoRow('계약시작일', state.contractStartDate),
            _buildInfoRow('계약종료일', state.contractEndDate),
            _buildInfoRow('공급세대수', '${state.totalSupplyHouseholdCount}세대'),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
