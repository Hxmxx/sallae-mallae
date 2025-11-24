import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import '../../domain/usecase/score_calculator.dart';
import '../../data/source/local/app_database.dart';
import '../../core/utils/logger.dart';

// 계산기 상태
class CalculatorState {
  final int homelessYears;
  final int dependentCount;
  final int accountYears;
  final int? totalScore;
  final List<ScoreHistory> history;

  CalculatorState({
    this.homelessYears = 0,
    this.dependentCount = 0,
    this.accountYears = 0,
    this.totalScore,
    this.history = const [],
  });

  CalculatorState copyWith({
    int? homelessYears,
    int? dependentCount,
    int? accountYears,
    int? totalScore,
    List<ScoreHistory>? history,
  }) {
    return CalculatorState(
      homelessYears: homelessYears ?? this.homelessYears,
      dependentCount: dependentCount ?? this.dependentCount,
      accountYears: accountYears ?? this.accountYears,
      totalScore: totalScore ?? this.totalScore,
      history: history ?? this.history,
    );
  }
}

class CalculatorViewModel extends StateNotifier<CalculatorState> {
  final AppDatabase _db;

  CalculatorViewModel(this._db) : super(CalculatorState()) {
    loadHistory();
  }

  Future<void> loadHistory() async {
    try {
      final history = await _db.getAllScoreHistories();
      state = state.copyWith(history: history);
    } catch (e) {
      logger.e('히스토리 로드 실패: $e');
    }
  }

  void updateHomelessYears(int years) {
    state = state.copyWith(homelessYears: years, totalScore: null);
  }

  void updateDependentCount(int count) {
    state = state.copyWith(dependentCount: count, totalScore: null);
  }

  void updateAccountYears(int years) {
    state = state.copyWith(accountYears: years, totalScore: null);
  }

  Future<void> calculateAndSave() async {
    final score = ScoreCalculator.calculateTotalScore(
      homelessYears: state.homelessYears,
      dependentCount: state.dependentCount,
      accountYears: state.accountYears,
    );

    state = state.copyWith(totalScore: score);

    // 히스토리 저장
    try {
      await _db.insertScoreHistory(
        ScoreHistoriesCompanion(
          homelessYears: drift.Value(state.homelessYears),
          dependentCount: drift.Value(state.dependentCount),
          accountYears: drift.Value(state.accountYears),
          totalScore: drift.Value(score),
        ),
      );
      await loadHistory();
    } catch (e) {
      logger.e('히스토리 저장 실패: $e');
    }
  }

  Future<void> deleteHistory(int id) async {
    try {
      await _db.deleteScoreHistory(id);
      await loadHistory();
    } catch (e) {
      logger.e('히스토리 삭제 실패: $e');
    }
  }
}

final calculatorViewModelProvider =
    StateNotifierProvider<CalculatorViewModel, CalculatorState>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return CalculatorViewModel(db);
});
