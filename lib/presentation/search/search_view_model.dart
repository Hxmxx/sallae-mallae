import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/model/subscription_notice_model.dart';
import '../../data/repository/subscription_repository.dart';
import '../../core/utils/logger.dart';

class SearchState {
  final String query;
  final List<SubscriptionNotice> results;
  final bool isLoading;
  final String? error;
  final int totalLoadedCount;

  SearchState({
    this.query = '',
    this.results = const [],
    this.isLoading = false,
    this.error,
    this.totalLoadedCount = 0,
  });

  SearchState copyWith({
    String? query,
    List<SubscriptionNotice>? results,
    bool? isLoading,
    String? error,
    int? totalLoadedCount,
  }) {
    return SearchState(
      query: query ?? this.query,
      results: results ?? this.results,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      totalLoadedCount: totalLoadedCount ?? this.totalLoadedCount,
    );
  }
}

class SearchViewModel extends StateNotifier<SearchState> {
  final SubscriptionRepository _repository;
  List<SubscriptionNotice> _allNotices = [];

  SearchViewModel(this._repository) : super(SearchState()) {
    _loadAllNotices();
  }

  Future<void> _loadAllNotices({String? query}) async {
    state = state.copyWith(isLoading: true);
    try {
      // SSR: 검색어가 있으면 API에 직접 요청
      _allNotices = await _repository.getSubscriptionNotices(
        page: 1, 
        perPage: 100, 
        query: query
      );
      logger.i('SearchViewModel: Loaded ${_allNotices.length} notices with query: $query');
      state = state.copyWith(
        isLoading: false,
        results: _allNotices, // SSR이므로 받은 데이터를 바로 결과로 사용
        totalLoadedCount: _allNotices.length,
        query: query ?? state.query,
      );
    } catch (e) {
      logger.e('검색 데이터 로드 실패: $e');
      state = state.copyWith(isLoading: false, error: '데이터를 불러오는데 실패했습니다.');
    }
  }

  Future<void> refresh() async {
    await _loadAllNotices(query: state.query);
  }

  void search(String query) {
    // 빈 검색어일 경우 초기화
    if (query.isEmpty) {
      _loadAllNotices(query: null);
      return;
    }
    // API 호출을 통한 검색 (Debounce 처리가 권장되지만 여기선 직접 호출)
    _loadAllNotices(query: query);
  }
}

final searchViewModelProvider = StateNotifierProvider<SearchViewModel, SearchState>((ref) {
  final repository = ref.watch(subscriptionRepositoryProvider);
  return SearchViewModel(repository);
});
