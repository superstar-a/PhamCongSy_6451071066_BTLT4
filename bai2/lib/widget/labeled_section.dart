import 'package:flutter/material.dart';

class LabeledSection extends StatelessWidget {
  final String label;
  final Widget child;

  const LabeledSection({super.key, required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        const SizedBox(height: 6),
        child,
      ],
    );
  }
}
