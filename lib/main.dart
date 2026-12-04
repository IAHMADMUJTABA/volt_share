import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'theme/app_theme.dart';
import 'Screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://xzlkdqduutarhaovabab.supabase.co',
    publishableKey: 'sb_publishable_M5oQ0kXeduKeXWwr6nueyg_SjhMAAG9',
  );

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
      home: const SplashScreen(),
    );
  }
}