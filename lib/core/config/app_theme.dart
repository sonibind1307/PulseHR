import 'package:flutter/material.dart';

import 'app_color.dart';

class AppTheme {
  static final Color primaryColor = AppColors.primary;
  static final Color secondaryColor = AppColors.secondary;

  static final TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold,color: AppColors.textPrimary),
    titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600,color: AppColors.textPrimary),
    bodyMedium: TextStyle(fontSize: 14,color: AppColors.textPrimary),
  );

  static ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
    useMaterial3: true,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: Colors.white,
    textTheme: textTheme,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      foregroundColor: Colors.black,
    ),
  );

  static ThemeData darkTheme = ThemeData.dark().copyWith(
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.dark,
    ),
    textTheme: textTheme.apply(bodyColor: Colors.white),
  );
}
