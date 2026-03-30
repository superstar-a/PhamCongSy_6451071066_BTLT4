import 'package:flutter/material.dart';

class SurveyViewModel extends ChangeNotifier {
  // Sở thích (checkbox - nhiều lựa chọn)
  final List<String> hobbies = [
    'Âm nhạc',
    'Thể thao',
    'Đọc sách',
    'Du lịch',
    'Nấu ăn',
    'Công nghệ',
  ];
  final Set<String> _selectedHobbies = {};
  Set<String> get selectedHobbies => _selectedHobbies;

  // Mức độ hài lòng (radio - 1 lựa chọn)
  final List<String> satisfactionLevels = [
    'Rất không hài lòng',
    'Không hài lòng',
    'Bình thường',
    'Hài lòng',
    'Rất hài lòng',
  ];
  String? _satisfaction;
  String? get satisfaction => _satisfaction;

  // Ghi chú
  final noteController = TextEditingController();

  bool _submitted = false;
  bool get submitted => _submitted;

  void toggleHobby(String hobby, bool? selected) {
    if (selected == true) {
      _selectedHobbies.add(hobby);
    } else {
      _selectedHobbies.remove(hobby);
    }
    notifyListeners();
  }

  void setSatisfaction(String? value) {
    _satisfaction = value;
    notifyListeners();
  }

  bool get isValid => _selectedHobbies.isNotEmpty && _satisfaction != null;

  String? get hobbiesError {
    if (_submitted && _selectedHobbies.isEmpty) {
      return 'Vui lòng chọn ít nhất 1 sở thích';
    }
    return null;
  }

  void submit(VoidCallback onSuccess) {
    _submitted = true;
    notifyListeners();
    if (isValid) onSuccess();
  }

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }
}
