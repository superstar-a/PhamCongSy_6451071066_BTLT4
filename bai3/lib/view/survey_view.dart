import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/survey_viewmodel.dart';
import '../widget/section_title.dart';

class SurveyView extends StatelessWidget {
  const SurveyView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SurveyViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Form khảo sát'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Sở thích
            const SectionTitle(title: 'Sở thích của bạn (chọn ít nhất 1)'),
            ...vm.hobbies.map((hobby) {
              return CheckboxListTile(
                title: Text(hobby),
                value: vm.selectedHobbies.contains(hobby),
                onChanged: (v) => vm.toggleHobby(hobby, v),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                dense: true,
              );
            }),
            if (vm.hobbiesError != null)
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 4),
                child: Text(
                  vm.hobbiesError!,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
            const SizedBox(height: 16),
            // Mức độ hài lòng
            const SectionTitle(title: 'Mức độ hài lòng'),
            ...vm.satisfactionLevels.map((level) {
              return RadioListTile<String>(
                title: Text(level),
                value: level,
                groupValue: vm.satisfaction,
                onChanged: vm.setSatisfaction,
                contentPadding: EdgeInsets.zero,
                dense: true,
              );
            }),
            if (vm.submitted && vm.satisfaction == null)
              const Padding(
                padding: EdgeInsets.only(left: 4, bottom: 4),
                child: Text(
                  'Vui lòng chọn mức độ hài lòng',
                  style: TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
            const SizedBox(height: 16),
            // Ghi chú
            const SectionTitle(title: 'Ghi chú thêm'),
            TextField(
              controller: vm.noteController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Nhập ghi chú...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                vm.submit(() {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Gửi khảo sát thành công!\n'
                        'Sở thích: ${vm.selectedHobbies.join(", ")}\n'
                        'Hài lòng: ${vm.satisfaction}',
                      ),
                      backgroundColor: Colors.green,
                    ),
                  );
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('GỬI KHẢO SÁT', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
