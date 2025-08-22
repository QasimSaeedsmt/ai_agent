import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData light = ThemeData(
    primaryColor: const Color(0xFF005AEE),
    brightness: Brightness.light,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    scaffoldBackgroundColor: Colors.white,
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF005AEE),
      secondary: Color(0xFF00BCD4),
    ),
  );

  static final ThemeData dark = ThemeData(
    primaryColor: const Color(0xFF005AEE),
    brightness: Brightness.dark,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    scaffoldBackgroundColor: const Color(0xFF121212),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF005AEE),
      secondary: Color(0xFF00BCD4),
    ),
  );
}
