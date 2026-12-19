// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'ridesure_theme.dart';

/// Role-aware GoSteady themes:
/// - Driver: Premium light theme with GoSteady green & deep navy accents.
/// - Commuter: Premium light theme with GoSteady green & mobility blue accents.
/// - Admin: Dark navy command-center theme with cyan, emerald & amber accents.
class GoSteadyThemes {
  const GoSteadyThemes._();

  // Admin Dark Command-Center Palette
  static const Color adminBg = Color(0xFF071426);
  static const Color adminSurface = Color(0xFF0D1F38);
  static const Color adminSurfaceElevated = Color(0xFF132948);
  static const Color adminBorder = Color(0xFF1E3A5F);
  static const Color adminCyan = Color(0xFF22D3EE);
  static const Color adminGreen = Color(0xFF10B981);
  static const Color adminAmber = Color(0xFFF59E0B);
  static const Color adminRed = Color(0xFFEF4444);
  static const Color adminTextPrimary = Color(0xFFF1F5F9);
  static const Color adminTextSecondary = Color(0xFF94A3B8);

  static ThemeData driverTheme() => RideSureTheme.light();

  static ThemeData commuterTheme() {
    final base = RideSureTheme.light();
    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(
        primary: RideSureColors.mobility,
        secondary: RideSureColors.emerald,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: RideSureColors.mobility,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  static ThemeData adminDarkTheme() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: adminCyan,
      brightness: Brightness.dark,
    ).copyWith(
      primary: adminCyan,
      onPrimary: adminBg,
      secondary: adminGreen,
      onSecondary: adminBg,
      surface: adminSurface,
      onSurface: adminTextPrimary,
      error: adminRed,
      onError: Colors.white,
    );

    final baseText = ThemeData.dark().textTheme;
    final textTheme = GoogleFonts.plusJakartaSansTextTheme(baseText).apply(
      bodyColor: adminTextPrimary,
      displayColor: adminTextPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: adminBg,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: adminSurface,
        foregroundColor: adminTextPrimary,
        elevation: 0,
        scrolledUnderElevation: 1,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: adminTextPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: adminSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: adminBorder),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: adminBg,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: adminBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: adminBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: adminCyan, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: adminGreen,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: adminTextPrimary,
          side: const BorderSide(color: adminBorder),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      dividerColor: adminBorder,
    );
  }
}
