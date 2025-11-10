import '../../core/utils/logger.dart';

class ScoreCalculatorService {
  /// 청약 가점 계산
  /// 
  /// [homelessMonths]: 무주택 기간 (개월)
  /// [dependents]: 부양가족 수
  /// [savingsMonths]: 청약통장 가입 기간 (개월)
  int calculateScore({
    required int homelessMonths,
    required int dependents,
    required int savingsMonths,
  }) {
    logger.d('가점 계산 시작: 무주택=$homelessMonths개월, 부양가족=$dependents명, 통장=$savingsMonths개월');
    
    final homelessScore = _calculateHomelessScore(homelessMonths);
    final dependentsScore = _calculateDependentsScore(dependents);
    final savingsScore = _calculateSavingsScore(savingsMonths);
    
    final totalScore = homelessScore + dependentsScore + savingsScore;
    
    logger.i('계산 결과: 무주택=${homelessScore}점, 부양가족=${dependentsScore}점, 통장=${savingsScore}점, 총점=$totalScore점');
    
    return totalScore;
  }
  
  /// 무주택 기간 점수 (최대 32점)
  int _calculateHomelessScore(int months) {
    final years = months ~/ 12;
    
    if (years >= 15) return 32;
    if (years >= 14) return 30;
    if (years >= 13) return 28;
    if (years >= 12) return 26;
    if (years >= 11) return 24;
    if (years >= 10) return 22;
    if (years >= 9) return 20;
    if (years >= 8) return 18;
    if (years >= 7) return 16;
    if (years >= 6) return 14;
    if (years >= 5) return 12;
    if (years >= 4) return 10;
    if (years >= 3) return 8;
    if (years >= 2) return 6;
    if (years >= 1) return 4;
    return 2;
  }
  
  /// 부양가족 수 점수 (최대 35점)
  int _calculateDependentsScore(int count) {
    if (count >= 6) return 35;
    if (count == 5) return 30;
    if (count == 4) return 25;
    if (count == 3) return 20;
    if (count == 2) return 15;
    if (count == 1) return 10;
    return 5;
  }
  
  /// 청약통장 가입기간 점수 (최대 17점)
  int _calculateSavingsScore(int months) {
    final years = months ~/ 12;
    
    if (years >= 15) return 17;
    if (years >= 14) return 16;
    if (years >= 13) return 15;
    if (years >= 12) return 14;
    if (years >= 11) return 13;
    if (years >= 10) return 12;
    if (years >= 9) return 11;
    if (years >= 8) return 10;
    if (years >= 7) return 9;
    if (years >= 6) return 8;
    if (years >= 5) return 7;
    if (years >= 4) return 6;
    if (years >= 3) return 5;
    if (years >= 2) return 4;
    if (years >= 1) return 3;
    return 2;
  }
  
  /// 가점 상세 분석
  Map<String, dynamic> getScoreBreakdown({
    required int homelessMonths,
    required int dependents,
    required int savingsMonths,
  }) {
    final homelessScore = _calculateHomelessScore(homelessMonths);
    final dependentsScore = _calculateDependentsScore(dependents);
    final savingsScore = _calculateSavingsScore(savingsMonths);
    final totalScore = homelessScore + dependentsScore + savingsScore;
    
    return {
      'homeless': {
        'score': homelessScore,
        'maxScore': 32,
        'months': homelessMonths,
      },
      'dependents': {
        'score': dependentsScore,
        'maxScore': 35,
        'count': dependents,
      },
      'savings': {
        'score': savingsScore,
        'maxScore': 17,
        'months': savingsMonths,
      },
      'total': {
        'score': totalScore,
        'maxScore': 84,
      },
    };
  }
}
