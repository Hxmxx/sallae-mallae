import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sallae_mallae/data/model/subscription_notice_model.dart';

final comparisonViewModelProvider =
    StateNotifierProvider<ComparisonViewModel, List<SubscriptionNotice>>((ref) {
  return ComparisonViewModel();
});

class ComparisonViewModel extends StateNotifier<List<SubscriptionNotice>> {
  ComparisonViewModel() : super([]);

  static const int maxSelection = 3;

  void toggleSelection(SubscriptionNotice notice) {
    if (state.contains(notice)) {
      state = state.where((element) => element != notice).toList();
    } else {
      if (state.length < maxSelection) {
        state = [...state, notice];
      }
    }
  }

  bool isSelected(SubscriptionNotice notice) {
    return state.contains(notice);
  }

  void clearSelection() {
    state = [];
  }
}
