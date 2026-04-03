import 'package:flutter/material.dart';

class YummyTheme {
  // Colors
  static const Color primary = Color(0xFFFF6B35);
  static const Color secondary = Color(0xFF2EC4B6);
  static const Color accent = Color(0xFFFFBF69);
  static const Color dark = Color(0xFF1A1A2E);
  static const Color white = Colors.white;
  static const Color grey = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFF5F5F5);

  // Text Styles
  static const TextStyle heading1 = TextStyle(
    fontSize: 24, fontWeight: FontWeight.bold, color: dark,
  );
  static const TextStyle heading2 = TextStyle(
    fontSize: 18, fontWeight: FontWeight.bold, color: dark,
  );
  static const TextStyle heading3 = TextStyle(
    fontSize: 16, fontWeight: FontWeight.w600, color: dark,
  );
  static const TextStyle bodyText = TextStyle(fontSize: 14, color: grey);
  static const TextStyle caption = TextStyle(fontSize: 12, color: grey);
  static const TextStyle cardTitle = TextStyle(
    fontSize: 16, fontWeight: FontWeight.bold, color: white,
  );
  static const TextStyle tagStyle = TextStyle(
    fontSize: 11, fontWeight: FontWeight.w600, color: white,
  );

  // ThemeData
  static ThemeData get themeData => ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme.light(
      primary: primary,
      secondary: secondary,
      surface: white,
    ),
    scaffoldBackgroundColor: lightGrey,
    appBarTheme: const AppBarTheme(
      backgroundColor: white,
      foregroundColor: dark,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: heading1,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: white,
      selectedItemColor: primary,
      unselectedItemColor: grey,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
    ),
    cardTheme: CardThemeData(
      color: white,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );
}