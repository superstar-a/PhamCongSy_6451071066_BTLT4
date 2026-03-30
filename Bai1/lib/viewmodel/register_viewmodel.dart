import 'package:flutter/material.dart';
import '../util/validators.dart';

class RegisterViewModel extends ChangeNotifier {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool _agreedToTerms = false;
  bool get agreedToTerms => _agreedToTerms;

  bool _submitted = false;
  bool get submitted => _submitted;

  void setAgreed(bool? value) {
    _agreedToTerms = value ?? false;
    notifyListeners();
  }

  bool get isFormValid {
    final nameOk = Validators.notEmpty(nameController.text, 'Họ tên') == null;
    final emailOk = Validators.email(emailController.text) == null;
    final passOk = Validators.password(passwordController.text) == null;
    return nameOk && emailOk && passOk && _agreedToTerms;
  }

  void submit(VoidCallback onSuccess) {
    _submitted = true;
    notifyListeners();
    if (isFormValid) {
      onSuccess();
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
