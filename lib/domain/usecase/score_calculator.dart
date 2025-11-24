class ScoreCalculator {
  // 무주택기간 (32점 만점)
  // 30세 미만 미혼 무주택자: 0점
  // 1년 미만: 2점, 1년 이상 ~ 2년 미만: 4점, ... 15년 이상: 32점
  static int calculateHomelessPeriodScore(int years) {
    if (years < 1) return 2;
    if (years >= 15) return 32;
    return 2 + (years * 2);
  }

  // 부양가족 수 (35점 만점)
  // 0명: 5점, 1명: 10점, ... 6명 이상: 35점
  static int calculateDependentScore(int count) {
    if (count < 0) return 5;
    if (count >= 6) return 35;
    return 5 + (count * 5);
  }

  // 청약통장 가입기간 (17점 만점)
  // 6개월 미만: 1점, 6개월 이상 ~ 1년 미만: 2점, ... 15년 이상: 17점
  static int calculateAccountPeriodScore(int years) {
    if (years < 1) return 2; // 6개월 이상 ~ 1년 미만 가정 (단순화)
    if (years >= 15) return 17;
    return 1 + years + 1; // 공식: 가입기간 + 1점 (1년 이상부터)
    // 정확한 공식:
    // 1년 미만: 2점
    // 1년 이상 ~ 2년 미만: 3점
    // ...
    // 15년 이상: 17점
  }

  static int calculateTotalScore({
    required int homelessYears,
    required int dependentCount,
    required int accountYears,
  }) {
    return calculateHomelessPeriodScore(homelessYears) +
        calculateDependentScore(dependentCount) +
        calculateAccountPeriodScore(accountYears);
  }
}
