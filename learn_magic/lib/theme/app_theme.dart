import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFF1A1A2E);
  static const surface = Color(0xFF252538);
  static const surfaceLight = Color(0xFF2E2E45);
  static const pink = Color(0xFFD63FA0);
  static const purple = Color(0xFF7C3AED);
  static const green = Color(0xFF3DBA6E);
  static const white = Color(0xFFFFFFFF);
  static const grey = Color(0xFF9E9EB8);
  static const greyDark = Color(0xFF3A3A55);
  static const cardDark = Color(0xFF1E1E35);
}

ThemeData buildAppTheme() {
  return ThemeData(
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.pink,
      secondary: AppColors.purple,
      surface: AppColors.surface,
    ),
    textTheme: GoogleFonts.interTextTheme(
      ThemeData.dark().textTheme,
    ).apply(bodyColor: AppColors.white, displayColor: AppColors.white),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      elevation: 0,
      centerTitle: true,
      foregroundColor: AppColors.white,
    ),
  );
}
