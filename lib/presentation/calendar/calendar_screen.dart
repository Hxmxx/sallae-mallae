import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import 'calendar_view_model.dart';

class CalendarScreen extends ConsumerWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(calendarViewModelProvider);
    final viewModel = ref.read(calendarViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('청약 일정'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => viewModel.loadEvents(),
          ),
        ],
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2024, 1, 1),
            lastDay: DateTime.utc(2026, 12, 31),
            focusedDay: state.focusedDay,
            selectedDayPredicate: (day) => isSameDay(state.selectedDay, day),
            onDaySelected: viewModel.onDaySelected,
            eventLoader: viewModel.getEventsForDay,
            calendarStyle: const CalendarStyle(
              markerDecoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const Divider(),
          Expanded(
            child: state.isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: viewModel.getEventsForDay(state.selectedDay!).length,
                    itemBuilder: (context, index) {
                      final event = viewModel.getEventsForDay(state.selectedDay!)[index];
                      return ListTile(
                        title: Text(event.houseName),
                        subtitle: Text(event.supplyAddress),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(event.recruitmentDate),
                            IconButton(
                              icon: const Icon(Icons.notifications_none),
                              onPressed: () {
                                // 알림 스케줄링 (예: 모집공고일 오전 9시)
                                // 실제로는 날짜 파싱 및 NotificationService 호출 필요
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('알림이 설정되었습니다')),
                                );
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
