/// 개발 및 테스트용 Mock 데이터
class MockData {
  static const List<Map<String, dynamic>> apartments = [
    {
      'id': '1',
      'name': '행복주택 A단지',
      'location': '서울시 강남구',
      'totalUnits': 500,
      'startDate': '2025-11-15',
    },
    {
      'id': '2',
      'name': '행복주택 B단지',
      'location': '서울시 송파구',
      'totalUnits': 300,
      'startDate': '2025-11-20',
    },
  ];
  
  static const List<Map<String, dynamic>> schedules = [
    {
      'id': '1',
      'apartmentName': '행복주택 A단지',
      'scheduleType': '청약 접수',
      'startDate': '2025-11-15',
      'endDate': '2025-11-17',
    },
    {
      'id': '2',
      'apartmentName': '행복주택 B단지',
      'scheduleType': '당첨자 발표',
      'startDate': '2025-11-25',
      'endDate': '2025-11-25',
    },
  ];
}
