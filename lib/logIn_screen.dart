import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final f = GlobalKey<FormState>();
  final email = TextEditingController();
  final pass = TextEditingController();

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
        const SnackBar(content: Text('Успішний логін (демо)')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Авторизація')),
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
                  const FlutterLogo(size: 72),
                  const SizedBox(height: 16),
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
                  ElevatedButton(onPressed: submit, child: const Text('Login')),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: () => Navigator.pushNamed(context, '/register'),
                    child: const Text('Sign up'),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/reset'),
                    child: const Text('Reset password'),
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
