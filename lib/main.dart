import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'Screens/login_screen.dart';

void main() {
  runApp(const VoltShareApp());
}

class VoltShareApp extends StatelessWidget {
  const VoltShareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VoltShare Pakistan',
      theme: AppTheme.darkTheme,
      home: const LoginScreen(),
    );
  }
}