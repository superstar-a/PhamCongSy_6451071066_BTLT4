import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/register_viewmodel.dart';
import '../util/validators.dart';
import '../widget/custom_text_field.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<RegisterViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng ký tài khoản'),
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
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Họ và tên',
                controller: vm.nameController,
                validator: (v) => Validators.notEmpty(v, 'Họ tên'),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Email',
                controller: vm.emailController,
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Mật khẩu',
                obscure: true,
                controller: vm.passwordController,
                validator: Validators.password,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Checkbox(
                    value: vm.agreedToTerms,
                    onChanged: (v) {
                      vm.setAgreed(v);
                    },
                  ),
                  const Expanded(
                    child: Text('Tôi đồng ý với điều khoản sử dụng'),
                  ),
                ],
              ),
              if (vm.submitted && !vm.agreedToTerms)
                const Padding(
                  padding: EdgeInsets.only(left: 12),
                  child: Text(
                    'Bạn phải đồng ý điều khoản',
                    style: TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: vm.isFormValid
                    ? () {
                        _formKey.currentState!.validate();
                        vm.submit(() {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Đăng ký thành công!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        });
                      }
                    : () {
                        vm.submit(() {});
                        _formKey.currentState!.validate();
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: vm.isFormValid ? Colors.blue : Colors.grey,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('ĐĂNG KÝ', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
