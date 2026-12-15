import 'package:cineflix/core/theme/app_color.dart';
import 'package:flutter/material.dart';


class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,

    scaffoldBackgroundColor: AppColors.backgroundColor,

    primaryColor: AppColors.primaryColor,

    colorScheme:  ColorScheme.dark(
      primary: AppColors.primaryColor,
      secondary: AppColors.secondaryColor,
      surface: AppColors.cardColor,
    ),

    appBarTheme:  AppBarTheme(
      backgroundColor: AppColors.backgroundColor,
      foregroundColor: AppColors.whiteColor,
      elevation: 0,
    ),

    bottomNavigationBarTheme:  BottomNavigationBarThemeData(
      backgroundColor: AppColors.backgroundColor,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: AppColors.secondaryColor,
    ),
  );
}