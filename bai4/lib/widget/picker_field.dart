import 'package:flutter/material.dart';

class PickerField extends StatelessWidget {
  final String label;
  final String? value;
  final String? errorText;
  final VoidCallback onTap;
  final IconData icon;

  const PickerField({
    super.key,
    required this.label,
    this.value,
    this.errorText,
    required this.onTap,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          errorText: errorText,
          suffixIcon: Icon(icon),
        ),
        child: Text(
          value ?? 'Chưa chọn',
          style: TextStyle(
            color: value != null ? Colors.black87 : Colors.grey,
          ),
        ),
      ),
    );
  }
}
