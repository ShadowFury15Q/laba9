import 'package:flutter/material.dart';
import 'theme.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import 'reset_password_screen.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      routes: {
        '/': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/reset': (_) => const ResetPasswordScreen(),
      },
    );
  }
}