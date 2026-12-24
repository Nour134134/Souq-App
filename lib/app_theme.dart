import 'package:flutter/material.dart';

class AppTheme {
  static const Color white = Color(0xFFFFFFFF);
  static const Color yellow = Color(0xFFFFC83D);
  static const Color charcoal = Color(0xFF252525);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: white,
    colorScheme: const ColorScheme.light(
      primary: charcoal,
      onPrimary: white,
      secondary: yellow,
      onSecondary: charcoal,
      secondaryContainer: yellow,
      onSecondaryContainer: charcoal,
      surface: white,
      onSurface: charcoal,
    ),
    appBarTheme: const AppBarTheme(backgroundColor: yellow, foregroundColor: charcoal),
    cardTheme: const CardThemeData(color: white, elevation: 2),
    navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: white, indicatorColor: yellow),
    elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(backgroundColor: yellow, foregroundColor: charcoal)),
    iconButtonTheme: IconButtonThemeData(style: IconButton.styleFrom(foregroundColor: charcoal)),
    progressIndicatorTheme: const ProgressIndicatorThemeData(color: yellow),
  );
}
