import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const bg = Color(0xFF0A0A0F);
  static const surface = Color(0xFF12121A);
  static const surface2 = Color(0xFF1A1A26);
  static const borderColor = Color(0xFF2A2A3D);
  static const accent = Color(0xFFC8F750);
  static const accent2 = Color(0xFF7C6AF7);
  static const danger = Color(0xFFF75050);
  static const textPrimary = Color(0xFFE8E8F0);
  static const textMuted = Color(0xFF6B6B88);
  static const doneColor = Color(0xFF3A3A52);
  static const priorityHigh = Color(0xFFF78080);
  static const priorityMedium = Color(0xFFF7B450);
  static const priorityLow = Color(0xFF50C8F7);

  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: accent,
          secondary: accent2,
          surface: surface,
          error: danger,
        ),
        textTheme: TextTheme(
          displayLarge: const TextStyle(
            fontFamily: 'Syne',
            fontSize: 40,
            fontWeight: FontWeight.w800,
            color: textPrimary,
            letterSpacing: -1,
          ),
          headlineLarge: const TextStyle(
            fontFamily: 'Syne',
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: textPrimary,
          ),
          headlineMedium: const TextStyle(
            fontFamily: 'Syne',
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
          bodyLarge: TextStyle(
            fontFamily: 'DM Mono',
            fontSize: 14,
            color: textPrimary,
            fontFamilyFallback: const ['monospace'],
          ),
          bodyMedium: TextStyle(
            fontFamily: 'DM Mono',
            fontSize: 13,
            color: textMuted,
            fontFamilyFallback: const ['monospace'],
          ),
          labelSmall: TextStyle(
            fontFamily: 'DM Mono',
            fontSize: 11,
            color: textMuted,
            letterSpacing: 1,
            fontFamilyFallback: const ['monospace'],
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: bg,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: borderColor),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: accent2, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: danger),
          ),
          hintStyle: const TextStyle(color: textMuted, fontSize: 14),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: accent,
            foregroundColor: bg,
            padding:
                const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontFamily: 'Syne',
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
            elevation: 0,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: textPrimary,
            side: const BorderSide(color: borderColor),
            padding:
                const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontFamily: 'DM Mono',
              fontSize: 13,
            ),
          ),
        ),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: surface2,
          contentTextStyle: TextStyle(color: textPrimary, fontSize: 13),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
        dividerColor: borderColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
          iconTheme: IconThemeData(color: textPrimary),
        ),
      );
}
