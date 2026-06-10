import 'package:flutter/material.dart';

abstract final class AppColors {
  static const background = Color(0xFF07110F);
  static const panel = Color(0xFF0D1C19);
  static const panelBright = Color(0xFF132A25);
  static const mint = Color(0xFF85E6C5);
  static const cyan = Color(0xFF7DD7E8);
  static const amber = Color(0xFFF2CE7E);
  static const coral = Color(0xFFE58E88);
  static const text = Color(0xFFE0F4EC);
  static const muted = Color(0xFF8BA69C);
}

ThemeData buildAppTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.mint,
    brightness: Brightness.dark,
    surface: AppColors.panel,
  );

  return ThemeData(
    brightness: Brightness.dark,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: 'monospace',
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: AppColors.text,
        fontSize: 34,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
      ),
      headlineSmall: TextStyle(
        color: AppColors.text,
        fontSize: 22,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: TextStyle(
        color: AppColors.text,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(color: AppColors.text, height: 1.4),
      bodyMedium: TextStyle(color: AppColors.muted, height: 1.4),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.mint,
        foregroundColor: AppColors.background,
        minimumSize: const Size(220, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(
          fontFamily: 'monospace',
          fontWeight: FontWeight.w700,
          fontSize: 16,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.text,
        minimumSize: const Size(220, 48),
        side: const BorderSide(color: AppColors.muted),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontFamily: 'monospace'),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(foregroundColor: AppColors.text),
    ),
    dividerColor: AppColors.panelBright,
    useMaterial3: true,
  );
}
