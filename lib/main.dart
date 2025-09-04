import 'package:assignment_wedding_venue/utils/auth_check_screen.dart';
import 'package:flutter/material.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wedding Planner',
      theme: AppTheme.weddingTheme, // Using your global theme
      debugShowCheckedModeBanner: false,
      home: const AuthCheckScreen(), // Start with the auth check screen
    );
  }
}
