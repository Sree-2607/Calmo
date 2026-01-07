import 'package:flutter/material.dart';

class CalmoTheme {
  static const Color primary = Color(0xFF8D9CF2);
  static const Color secondary = Color(0xFFA7B2F2);
  static const Color background = Color(0xFFF4F6FF);
  static const Color calmGreen = Color(0xFF9FC053);

  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: background,
      primaryColor: primary,
      fontFamily: 'Inter',
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 14,
          ),
        ),
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: TextStyle(
          fontSize: 15,
          height: 1.5,
        ),
      ),
    );
  }
}
