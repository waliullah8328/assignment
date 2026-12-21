import 'package:flutter/material.dart';

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xff315b45),
      surface: const Color(0xfff8f8f4),
      surfaceContainerLow: Colors.white,
      surfaceContainerHighest: const Color(0xffeff2ed),
    ),
    scaffoldBackgroundColor: const Color(0xfff8f8f4),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xfff8f8f4),
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
    ),
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xff89b899),
      brightness: Brightness.dark,
      surface: const Color(0xff171d19),
      surfaceContainerLow: const Color(0xff242c26),
      surfaceContainerHighest: const Color(0xff303a32),
    ),
    scaffoldBackgroundColor: const Color(0xff171d19),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xff171d19),
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: const Color(0xff242c26),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xff242c26),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
    ),
  );
}
