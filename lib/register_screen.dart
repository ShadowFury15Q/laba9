import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final f = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final pass = TextEditingController();

  String? vReq(String? v) => (v == null || v.trim().isEmpty) ? 'Обовʼязкове поле' : null;
  String? vEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'Обовʼязкове поле';
    final r = RegExp(r'^[\w\.\-]+@[\w\-]+\.[\w\.\-]+$');
    if (!r.hasMatch(v.trim())) return 'Невірний email';
    return null;
  }
  String? vPass(String? v) {
    if (v == null || v.isEmpty) return 'Обовʼязкове поле';
    if (v.length < 7) return 'Пароль від 7 символів';
    return null;
  }

  void submit() {
    if (f.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Реєстрація пройшла (демо)')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Реєстрація')),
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
                    controller: name,
                    decoration: const InputDecoration(labelText: 'Імʼя користувача'),
                    validator: vReq,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Email'),
                    validator: vEmail,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: pass,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Пароль'),
                    validator: vPass,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: submit, child: const Text('Create account')),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Назад до логіну'),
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
