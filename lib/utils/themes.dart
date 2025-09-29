import 'package:flutter/material.dart';
import 'constants.dart';

class AppThemes {
  static final ThemeData darkTheme = ThemeData(
    primaryColor: AppConstants.primaryColor,
    scaffoldBackgroundColor: AppConstants.scaffoldColor,
    appBarTheme: AppBarTheme(
      backgroundColor: AppConstants.primaryColor,
      foregroundColor: AppConstants.textColor,
      elevation: 0,
      centerTitle: true,
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppConstants.textColor,
      ),
      displayMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppConstants.textColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: AppConstants.textColor,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: AppConstants.textSecondaryColor,
      ),
    ),
    cardColor: AppConstants.cardColor,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppConstants.secondaryColor,
        foregroundColor: AppConstants.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
    ),
  );
}