import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/personal_info_viewmodel.dart';
import '../util/validators.dart';
import '../widget/labeled_section.dart';

class PersonalInfoView extends StatefulWidget {
  const PersonalInfoView({super.key});

  @override
  State<PersonalInfoView> createState() => _PersonalInfoViewState();
}

class _PersonalInfoViewState extends State<PersonalInfoView> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PersonalInfoViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Thông tin cá nhân'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Tên
              TextFormField(
                controller: vm.nameController,
                validator: (v) => Validators.notEmpty(v, 'Tên'),
                decoration: const InputDecoration(
                  labelText: 'Họ và tên',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              // Tuổi
              TextFormField(
                controller: vm.ageController,
                keyboardType: TextInputType.number,
                validator: (v) => Validators.positiveInt(v, 'Tuổi'),
                decoration: const InputDecoration(
                  labelText: 'Tuổi',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              // Giới tính
              DropdownButtonFormField<String>(
                value: vm.gender,
                hint: const Text('Chọn giới tính'),
                items: vm.genderOptions
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: vm.setGender,
                validator: (v) => v == null ? 'Vui lòng chọn giới tính' : null,
                decoration: const InputDecoration(
                  labelText: 'Giới tính',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              // Tình trạng hôn nhân
              LabeledSection(
                label: 'Tình trạng hôn nhân',
                child: Column(
                  children: vm.maritalOptions.map((option) {
                    return RadioListTile<String>(
                      title: Text(option),
                      value: option,
                      groupValue: vm.maritalStatus,
                      onChanged: (v) => vm.setMaritalStatus(v!),
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),
              // Mức thu nhập
              LabeledSection(
                label: 'Mức thu nhập: ${vm.incomeLevelLabel}',
                child: Slider(
                  value: vm.income,
                  min: 1,
                  max: 30,
                  divisions: 29,
                  label: vm.incomeLevelLabel,
                  
                  onChanged: vm.setIncome,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Lưu thành công!\nTên: ${vm.nameController.text}\n'
                          'Tuổi: ${vm.ageController.text}\nGiới tính: ${vm.gender}\n'
                          'Hôn nhân: ${vm.maritalStatus}\nThu nhập: ${vm.incomeLevelLabel}',
                        ),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('LƯU THÔNG TIN', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
