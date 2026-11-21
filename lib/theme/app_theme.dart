import 'package:flutter/material.dart';

class AppTheme {
  
  static const Color backgroundStart = Color(0xFF06131C);
  static const Color backgroundEnd = Color(0xFF040B11);
  static const Color cardColor = Color(0xFF0A1924);
  static const Color cardBorder = Color(0xFF163244);
  static const Color inputFill = Color(0xFF11222E);
  static const Color electricCyan = Color(0xFF00D8FF);
  
  static ThemeData get darkTheme {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: backgroundEnd,
      colorScheme: const ColorScheme.dark(
        primary: electricCyan,
        surface: cardColor,
      ),
      
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: inputFill,
        labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: electricCyan, width: 1.5),
        ),
      ),
    );
  }
}