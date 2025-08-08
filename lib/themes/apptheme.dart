// lib/theme/app_colors.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // --- Primary --- //
  static const Color primary = Color(0xFF8CD0B7);

  // --- Secondary --- //
  // static const Color secondary = Color(0xFF...);

  // --- Tertiary --- //
  // static const Color tertiary = Color(0xFF...);

  // --- Background --- //
  static const Color lightScaffoldBackground = Color(0xFFFFFFFF);
  static const Color darkScaffoldBackground = Color(
    0xFF121212,
  ); // A common dark theme background

  // --- Text --- //
  static const Color lightTextColor = Color(0xFF000000);
  static const Color darkTextColor = Color(0xFFFFFFFF);
}

class AppTheme {
  //
  // Light Theme Data
  //
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.lightScaffoldBackground,
    textTheme: GoogleFonts.robotoTextTheme(
      const TextTheme(
        displayLarge: TextStyle(color: AppColors.lightTextColor),
        displayMedium: TextStyle(color: AppColors.lightTextColor),
        displaySmall: TextStyle(color: AppColors.lightTextColor),
        headlineLarge: TextStyle(color: AppColors.lightTextColor),
        headlineMedium: TextStyle(color: AppColors.lightTextColor),
        headlineSmall: TextStyle(color: AppColors.lightTextColor),
        titleLarge: TextStyle(color: AppColors.lightTextColor),
        titleMedium: TextStyle(color: AppColors.lightTextColor),
        titleSmall: TextStyle(color: AppColors.lightTextColor),
        bodyLarge: TextStyle(color: AppColors.lightTextColor),
        bodyMedium: TextStyle(color: AppColors.lightTextColor),
        bodySmall: TextStyle(color: AppColors.lightTextColor),
        labelLarge: TextStyle(color: AppColors.lightTextColor),
        labelMedium: TextStyle(color: AppColors.lightTextColor),
        labelSmall: TextStyle(color: AppColors.lightTextColor),
      ),
    ),
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      surface: AppColors.lightScaffoldBackground,
    ),
  );

  //
  // Dark Theme Data
  //
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.darkScaffoldBackground,
    textTheme: GoogleFonts.robotoTextTheme(
      const TextTheme(
        displayLarge: TextStyle(color: AppColors.darkTextColor),
        displayMedium: TextStyle(color: AppColors.darkTextColor),
        displaySmall: TextStyle(color: AppColors.darkTextColor),
        headlineLarge: TextStyle(color: AppColors.darkTextColor),
        headlineMedium: TextStyle(color: AppColors.darkTextColor),
        headlineSmall: TextStyle(color: AppColors.darkTextColor),
        titleLarge: TextStyle(color: AppColors.darkTextColor),
        titleMedium: TextStyle(color: AppColors.darkTextColor),
        titleSmall: TextStyle(color: AppColors.darkTextColor),
        bodyLarge: TextStyle(color: AppColors.darkTextColor),
        bodyMedium: TextStyle(color: AppColors.darkTextColor),
        bodySmall: TextStyle(color: AppColors.darkTextColor),
        labelLarge: TextStyle(color: AppColors.darkTextColor),
        labelMedium: TextStyle(color: AppColors.darkTextColor),
        labelSmall: TextStyle(color: AppColors.darkTextColor),
      ),
    ),
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,

      surface: AppColors.darkScaffoldBackground,
    ),
  );
}
