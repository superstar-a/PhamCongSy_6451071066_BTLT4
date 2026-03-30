import 'package:flutter/material.dart';
import '../util/date_time_util.dart';

class AppointmentViewModel extends ChangeNotifier {
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String? _selectedService;
  bool _submitted = false;

  DateTime? get selectedDate => _selectedDate;
  TimeOfDay? get selectedTime => _selectedTime;
  String? get selectedService => _selectedService;
  bool get submitted => _submitted;

  final List<String> services = [
    'Cắt tóc',
    'Gội đầu',
    'Nhuộm tóc',
    'Uốn tóc',
    'Phục hồi tóc',
  ];

  String? get formattedDate =>
      _selectedDate != null ? DateTimeUtil.formatDate(_selectedDate!) : null;

  String? get formattedTime => _selectedTime != null
      ? '${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}'
      : null;

  void setDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void setTime(TimeOfDay time) {
    _selectedTime = time;
    notifyListeners();
  }

  void setService(String? service) {
    _selectedService = service;
    notifyListeners();
  }

  String? get dateError {
    if (!_submitted) return null;
    if (_selectedDate == null) return 'Vui lòng chọn ngày';
    if (DateTimeUtil.isPastDate(_selectedDate!)) return 'Ngày không được là ngày trong quá khứ';
    return null;
  }

  String? get timeError {
    if (!_submitted && _selectedTime != null) return null;
    if (_submitted && _selectedTime == null) return 'Vui lòng chọn giờ';
    return null;
  }

  String? get serviceError {
    if (_submitted && _selectedService == null) return 'Vui lòng chọn dịch vụ';
    return null;
  }

  bool get isValid =>
      _selectedDate != null &&
      !DateTimeUtil.isPastDate(_selectedDate!) &&
      _selectedTime != null &&
      _selectedService != null;

  void submit(VoidCallback onSuccess) {
    _submitted = true;
    notifyListeners();
    if (isValid) onSuccess();
  }
}
