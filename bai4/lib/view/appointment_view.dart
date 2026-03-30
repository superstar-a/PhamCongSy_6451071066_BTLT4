import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/appointment_viewmodel.dart';
import '../widget/picker_field.dart';

class AppointmentView extends StatelessWidget {
  const AppointmentView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AppointmentViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Đặt lịch hẹn'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Date picker
            PickerField(
              label: 'Ngày hẹn',
              value: vm.formattedDate,
              errorText: vm.dateError,
              icon: Icons.calendar_today,
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (picked != null) vm.setDate(picked);
              },
            ),
            const SizedBox(height: 16),
            // Time picker
            PickerField(
              label: 'Giờ hẹn',
              value: vm.formattedTime,
              errorText: vm.timeError,
              icon: Icons.access_time,
              onTap: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (picked != null) vm.setTime(picked);
              },
            ),
            const SizedBox(height: 16),
            // Dropdown dịch vụ
            DropdownButtonFormField<String>(
              value: vm.selectedService,
              hint: const Text('Chọn dịch vụ'),
              items: vm.services
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: vm.setService,
              decoration: InputDecoration(
                labelText: 'Dịch vụ',
                border: const OutlineInputBorder(),
                errorText: vm.serviceError,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                vm.submit(() {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Đặt lịch thành công!\n'
                        'Ngày: ${vm.formattedDate}\n'
                        'Giờ: ${vm.formattedTime}\n'
                        'Dịch vụ: ${vm.selectedService}',
                      ),
                      backgroundColor: Colors.green,
                    ),
                  );
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('ĐẶT LỊCH', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
