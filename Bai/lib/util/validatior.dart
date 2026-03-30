class Validatior {
  static String? notEmpty(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty){
      return '$fieldName không được để trống';
    }
    return null;
}
  static String? email(String? value){
    if(value == null || value.trim().isEmpty) return 'Email không được để trống';
    final regex = RegExp()
  }
}