import 'package:flutter/material.dart';

class AppTheme {
  static const Color background = Color(0xFF080808);
  static const Color cardBackground = Color(0xFF121212);
  static const Color border = Color(0xFF292929);
  static const Color primary = Color(0xFF00F5B5);
  static const Color secondaryText = Color(0xFF777777);

  static ThemeData theme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    primaryColor: primary,
    useMaterial3: true,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      surface: background,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      elevation: 0,
      centerTitle: false,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: cardBackground,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(9),
        ),
        borderSide: BorderSide(
          color: border,
        ),
      ),
    ),
  );
}
