import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});
  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final f = GlobalKey<FormState>();
  final email = TextEditingController();

  String? vReq(String? v) => (v == null || v.trim().isEmpty) ? 'Обовʼязкове поле' : null;
  String? vEmail(String? v) {
    final e = v?.trim() ?? '';
    if (e.isEmpty) return 'Обовʼязкове поле';
    final re = RegExp(r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');
    return re.hasMatch(e) ? null : 'Некоректний email';
  }

  void submit() {
    if (f.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Лінк на відновлення надіслано на: ${email.text.trim()}')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Відновлення пароля')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: f,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: email,
                    decoration: const InputDecoration(labelText: 'Email'),
                    keyboardType: TextInputType.emailAddress,
                    validator: vEmail,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: submit, child: const Text('Надіслати лінк')),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('На екран логіну'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
