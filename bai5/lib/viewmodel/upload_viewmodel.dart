import 'package:flutter/material.dart';
import '../util/validators.dart';

class UploadViewModel extends ChangeNotifier {
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  String? _cvFileName;
  String? _cvFilePath;
  bool _confirmed = false;
  bool _submitted = false;

  String? get cvFileName => _cvFileName;
  bool get confirmed => _confirmed;
  bool get submitted => _submitted;

  void setCvFile(String name, String path) {
    _cvFileName = name;
    _cvFilePath = path;
    notifyListeners();
  }

  void setConfirmed(bool? value) {
    _confirmed = value ?? false;
    notifyListeners();
  }

  bool get isValid {
    final nameOk = Validators.notEmpty(nameController.text, 'Tên') == null;
    final emailOk = Validators.email(emailController.text) == null;
    return nameOk && emailOk && _cvFileName != null && _confirmed;
  }

  String? get cvError {
    if (_submitted && _cvFileName == null) return 'Vui lòng upload file CV';
    return null;
  }

  String? get confirmError {
    if (_submitted && !_confirmed) return 'Vui lòng xác nhận thông tin';
    return null;
  }

  void submit(VoidCallback onSuccess) {
    _submitted = true;
    notifyListeners();
    if (isValid) onSuccess();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }
}
