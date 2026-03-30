import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import '../viewmodel/upload_viewmodel.dart';
import '../util/validators.dart';
import '../widget/file_picker_button.dart';

class UploadView extends StatefulWidget {
  const UploadView({super.key});

  @override
  State<UploadView> createState() => _UploadViewState();
}

class _UploadViewState extends State<UploadView> {
  final _formKey = GlobalKey<FormState>();

  Future<void> _pickFile(UploadViewModel vm) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );
    if (result != null && result.files.isNotEmpty) {
      final file = result.files.first;
      vm.setCvFile(file.name, file.path ?? '');
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UploadViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload hồ sơ'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          autovalidateMode: vm.submitted
              ? AutovalidateMode.always
              : AutovalidateMode.disabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: vm.nameController,
                validator: (v) => Validators.notEmpty(v, 'Họ tên'),
                decoration: const InputDecoration(
                  labelText: 'Họ và tên',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: vm.emailController,
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              // File picker
              const Text(
                'Upload CV (PDF, DOC, DOCX)',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              FilePickerButton(
                fileName: vm.cvFileName,
                errorText: vm.cvError,
                onTap: () => _pickFile(vm),
              ),
              const SizedBox(height: 16),
              // Xác nhận
              Row(
                children: [
                  Checkbox(
                    value: vm.confirmed,
                    onChanged: vm.setConfirmed,
                  ),
                  const Expanded(
                    child: Text('Tôi xác nhận thông tin trên là chính xác'),
                  ),
                ],
              ),
              if (vm.confirmError != null)
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Text(
                    vm.confirmError!,
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  vm.submit(() {
                    _formKey.currentState!.validate();
                    if (vm.isValid) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Nộp hồ sơ thành công!\n'
                            'Tên: ${vm.nameController.text}\n'
                            'Email: ${vm.emailController.text}\n'
                            'File: ${vm.cvFileName}',
                          ),
                          backgroundColor: Colors.green,
                        ),
                      );
                    } else {
                      _formKey.currentState!.validate();
                    }
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('NỘP HỒ SƠ', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
