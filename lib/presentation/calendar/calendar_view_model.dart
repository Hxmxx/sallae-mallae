import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../data/repository/subscription_repository.dart';
import '../../data/model/subscription_notice_model.dart';
import '../../core/utils/logger.dart';

// 캘린더 상태
class CalendarState {
  final DateTime focusedDay;
  final DateTime? selectedDay;
  final Map<DateTime, List<SubscriptionNotice>> events;
  final bool isLoading;

  CalendarState({
    required this.focusedDay,
    this.selectedDay,
    this.events = const {},
    this.isLoading = false,
  });

  CalendarState copyWith({
    DateTime? focusedDay,
    DateTime? selectedDay,
    Map<DateTime, List<SubscriptionNotice>>? events,
    bool? isLoading,
  }) {
    return CalendarState(
      focusedDay: focusedDay ?? this.focusedDay,
      selectedDay: selectedDay ?? this.selectedDay,
      events: events ?? this.events,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

// 캘린더 뷰모델
class CalendarViewModel extends StateNotifier<CalendarState> {
  final SubscriptionRepository _repository;

  CalendarViewModel(this._repository)
      : super(CalendarState(focusedDay: DateTime.now(), selectedDay: DateTime.now())) {
    loadEvents();
  }

  Future<void> loadEvents() async {
    state = state.copyWith(isLoading: true);
    try {
      // TODO: 실제로는 월별 데이터 조회 또는 전체 데이터 캐싱 후 필터링
      // 현재는 예시로 1페이지 데이터만 가져옴
      final notices = await _repository.getSubscriptionNotices(page: 1, perPage: 100);
      
      final events = <DateTime, List<SubscriptionNotice>>{};
      for (var notice in notices) {
        // 모집공고일 기준 이벤트 매핑 (날짜 파싱 필요)
        // 예: 2025-11-24
        try {
          final date = DateTime.parse(notice.recruitmentDate);
          final key = DateTime(date.year, date.month, date.day); // 시간 제거
          if (events[key] == null) {
            events[key] = [];
          }
          events[key]!.add(notice);
        } catch (e) {
          logger.w('날짜 파싱 실패: ${notice.recruitmentDate}');
        }
      }
      
      state = state.copyWith(events: events, isLoading: false);
    } catch (e) {
      logger.e('이벤트 로드 실패: $e');
      state = state.copyWith(isLoading: false);
    }
  }

  void onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(state.selectedDay, selectedDay)) {
      state = state.copyWith(selectedDay: selectedDay, focusedDay: focusedDay);
    }
  }

  List<SubscriptionNotice> getEventsForDay(DateTime day) {
    final key = DateTime(day.year, day.month, day.day);
    return state.events[key] ?? [];
  }
}

// Provider
final calendarViewModelProvider = StateNotifierProvider<CalendarViewModel, CalendarState>((ref) {
  final repository = ref.watch(subscriptionRepositoryProvider);
  return CalendarViewModel(repository);
});
