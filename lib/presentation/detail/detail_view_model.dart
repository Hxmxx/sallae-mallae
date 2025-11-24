import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/model/subscription_notice_model.dart';
import '../../data/source/local/app_database.dart';
import '../../core/utils/logger.dart';

class DetailViewModel extends StateNotifier<SubscriptionNotice> {
  final AppDatabase _db;

  DetailViewModel(this._db, SubscriptionNotice notice) : super(notice);

  Future<void> toggleFavorite() async {
    final newStatus = !state.isFavorite;
    try {
      await _db.toggleFavorite(state.pblancNo, state.houseManageNo, newStatus);
      state = state.copyWith(isFavorite: newStatus);
    } catch (e) {
      logger.e('즐겨찾기 토글 실패: $e');
    }
  }
}

final detailViewModelProvider = StateNotifierProvider.family<DetailViewModel, SubscriptionNotice, SubscriptionNotice>((ref, notice) {
  final db = ref.watch(appDatabaseProvider);
  return DetailViewModel(db, notice);
});
