// lib/theme/app_theme.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFF050505);
  static const surface = Color(0xFF13131A);
  static const card = Color(0xFF1C1C28);
  static const accent = Color(0xFFFF6B35);
  static const accentSoft = Color(0xFF2A1F1A);
  static const lime = Color(0xFFD4FF3C);
  static const text = Color(0xFFF0EEF6);
  static const textSub = Color(0xFF8884A0);
  static const border = Color(0xFF252535);
  static const purple = Color(0xFF7C5CFC);
}

class AppTheme {
  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      background: AppColors.background,
      surface: AppColors.surface,
      primary: AppColors.accent,
      secondary: AppColors.lime,
    ),
    textTheme: GoogleFonts.spaceGroteskTextTheme().apply(
      bodyColor: AppColors.text,
      displayColor: AppColors.text,
    ),
    useMaterial3: true,
  );
}