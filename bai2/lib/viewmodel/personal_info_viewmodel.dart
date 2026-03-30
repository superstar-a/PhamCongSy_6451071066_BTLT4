import 'package:flutter/material.dart';
import '../util/validators.dart';

class PersonalInfoViewModel extends ChangeNotifier {
  final nameController = TextEditingController();
  final ageController = TextEditingController();

  String? _gender;
  String? get gender => _gender;

  String _maritalStatus = 'Độc thân';
  String get maritalStatus => _maritalStatus;

  double _income = 5;
  double get income => _income;

  final List<String> genderOptions = ['Nam', 'Nữ', 'Khác'];
  final List<String> maritalOptions = ['Độc thân', 'Đã kết hôn', 'Ly hôn'];

  void setGender(String? value) {
    _gender = value;
    notifyListeners();
  }

  void setMaritalStatus(String value) {
    _maritalStatus = value;
    notifyListeners();
  }

  void setIncome(double value) {
    _income = value;
    notifyListeners();
  }

  String get incomeLevelLabel {
    if (_income <= 3) return 'Dưới 3 triệu';
    if (_income <= 10) return '3 - 10 triệu';
    if (_income <= 20) return '10 - 20 triệu';
    return 'Trên 20 triệu';
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    super.dispose();
  }
}
