import 'package:flutter/material.dart';

class FilePickerButton extends StatelessWidget {
  final String? fileName;
  final String? errorText;
  final VoidCallback onTap;

  const FilePickerButton({
    super.key,
    this.fileName,
    this.errorText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton.icon(
          onPressed: onTap,
          icon: const Icon(Icons.upload_file),
          label: Text(
            fileName != null ? 'Đã chọn: $fileName' : 'Chọn file CV',
            overflow: TextOverflow.ellipsis,
          ),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            side: BorderSide(
              color: errorText != null ? Colors.red : Colors.grey,
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 12),
            child: Text(
              errorText!,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }
}
