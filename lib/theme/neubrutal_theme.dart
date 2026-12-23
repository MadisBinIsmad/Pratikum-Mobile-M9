import 'package:flutter/material.dart';

class NeoColors {
  const NeoColors._();

  static const black = Color(0xFF000000);
  static const white = Color(0xFFFFFFFF);
  static const cream = Color(0xFFF4F1E4);
  static const yellow = Color(0xFFFFD93D);
  static const blue = Color(0xFF4D96FF);
  static const red = Color(0xFFFF6B6B);
  static const green = Color(0xFF6BCB77);
  static const purple = Color(0xFFC77DFF);
  static const pink = Color(0xFFFF9EC4);
  static const grey = Color(0xFFBDBDBD);
  static const black87 = Color(0xDD000000);
}

class NeoTheme {
  const NeoTheme._();
  static const double borderWidth = 3.0;
  static const Offset shadowOffset = Offset(4, 4);
  static ThemeData build() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: NeoColors.blue,
      onPrimary: NeoColors.white,
      secondary: NeoColors.yellow,
      onSecondary: NeoColors.black,
      error: NeoColors.red,
      onError: NeoColors.white,
      surface: NeoColors.cream,
      onSurface: NeoColors.black,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: NeoColors.cream,
      fontFamily: 'Roboto',
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontWeight: FontWeight.w900,
          letterSpacing: -0.5,
          color: NeoColors.black,
        ),
        titleLarge: TextStyle(
          fontWeight: FontWeight.w900,
          letterSpacing: -0.5,
          color: NeoColors.black,
        ),
        titleMedium: TextStyle(
          fontWeight: FontWeight.w900,
          color: NeoColors.black,
        ),
        bodyLarge: TextStyle(
          fontWeight: FontWeight.w700,
          color: NeoColors.black,
        ),
        bodyMedium: TextStyle(
          fontWeight: FontWeight.w700,
          color: NeoColors.black,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: NeoColors.yellow,
        foregroundColor: NeoColors.black,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w900,
          letterSpacing: -0.5,
          color: NeoColors.black,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: NeoColors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),
        labelStyle: const TextStyle(
          fontWeight: FontWeight.w900,
          color: NeoColors.black,
        ),
        hintStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          color: Colors.black54,
        ),
        prefixIconColor: NeoColors.black,
        suffixIconColor: NeoColors.black,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: const BorderSide(
            color: NeoColors.black,
            width: borderWidth,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: const BorderSide(
            color: NeoColors.black,
            width: borderWidth,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: const BorderSide(
            color: NeoColors.black,
            width: borderWidth + 1,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: const BorderSide(
            color: NeoColors.red,
            width: borderWidth,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: const BorderSide(
            color: NeoColors.red,
            width: borderWidth + 1,
          ),
        ),
        errorStyle: const TextStyle(
          fontWeight: FontWeight.w900,
          color: NeoColors.red,
        ),
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: NeoColors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide(color: NeoColors.black, width: borderWidth + 1),
        ),
      ),
    );
  }
}
