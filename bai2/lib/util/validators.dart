class Validators {
  static String? notEmpty(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName không được để trống';
    }
    return null;
  }

  static String? positiveInt(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName không được để trống';
    }
    final n = int.tryParse(value.trim());
    if (n == null || n <= 0) {
      return '$fieldName phải là số nguyên dương';
    }
    return null;
  }
}
