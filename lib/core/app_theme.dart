import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF3D82E8);

  // Dark theme
  static const Color darkBackground = Color(0xFF1C2135); // scaffold background
  static const Color darkAppBar = Color(
    0xFF24263B,
  ); // custom app bar background
  static const Color darkCard = Color(0xFF333244);

  // Light theme
  static const Color lightBackground = Color(0xffF8F9FA);
  static const Color lightAppBar = Colors.white;
  static const Color lightCard = Colors.white;

  // BMI result colors
  static const Color normal = Color(0xFF1DB26B);
  static const Color warning = Color(0xFFF2A33A);
  static const Color danger = Color(0xFFE5484D);
}

extension ThemeColors on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get appBarColor =>
      isDark ? AppColors.darkAppBar : AppColors.lightAppBar;

  Color get surfaceCard => isDark ? AppColors.darkCard : AppColors.lightCard;

  Color get mainText => isDark ? Colors.white : const Color(0xFF2D2F3A);

  Color get mutedText => isDark ? Colors.white54 : const Color(0xFF6B7280);
}

class AppTheme {
  AppTheme._();

  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    ).copyWith(primary: AppColors.primary),
  );

  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
    ).copyWith(primary: AppColors.primary),
  );
}
