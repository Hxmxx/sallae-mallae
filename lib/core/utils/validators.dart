class Validators {
  Validators._();
  
  static String? validateNotEmpty(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? '값'}을(를) 입력해주세요';
    }
    return null;
  }
  
  static String? validateNumber(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? '숫자'}를 입력해주세요';
    }
    
    if (int.tryParse(value) == null) {
      return '올바른 숫자를 입력해주세요';
    }
    
    return null;
  }
  
  static String? validateRange(
    String? value, {
    required int min,
    required int max,
    String? fieldName,
  }) {
    final numberError = validateNumber(value, fieldName: fieldName);
    if (numberError != null) return numberError;
    
    final number = int.parse(value!);
    if (number < min || number > max) {
      return '$min ~ $max 사이의 값을 입력해주세요';
    }
    
    return null;
  }
}
