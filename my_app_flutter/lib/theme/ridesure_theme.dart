// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// GoSteady Mobility Design System.
/// Palette harmonized with the official GoSteady logo:
/// deep navy wordmark, emerald/teal primary actions, mobility blue navigation,
/// and restrained coral-pink accent for urgent heart/SOS states.
class RideSureColors {
  const RideSureColors._();

  // Core GoSteady brand tones (harmonized with reference petrol-navy + crisp light slate)
  static const Color navy = Color(0xFF0B3B59);
  static const Color navySoft = Color(0xFF164E6E);
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF1F5F9);
  static const Color border = Color(0xFFE2E8F0);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);

  // Mobility blue & cyan accents from logo pin
  static const Color mobility = Color(0xFF0B3B59);
  static const Color mobilitySoft = Color(0xFFE0F2FE);
  static const Color cyan = Color(0xFF0891B2);

  // Emerald/teal green from GoSteady wordmark & pin
  static const Color emerald = Color(0xFF00997A);
  static const Color emeraldBright = Color(0xFF00B894);
  static const Color emeraldSoft = Color(0xFFE6F7F3);

  // Semantic states
  static const Color amber = Color(0xFFD97706);
  static const Color amberSoft = Color(0xFFFFFBEB);

  static const Color emergency = Color(0xFFDC2626);
  static const Color emergencySoft = Color(0xFFFEF2F2);
  static const Color heartAccent = Color(0xFFEC2667);
  static const Color heartSoft = Color(0xFFFDE8EF);

  static const Color aiViolet = Color(0xFF6D28D9);
  static const Color aiVioletSoft = Color(0xFFF5F3FF);

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1266E3), Color(0xFF00A884)],
  );
}

class RideSureTheme {
  const RideSureTheme._();

  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: RideSureColors.emerald,
      brightness: Brightness.light,
    ).copyWith(
      primary: RideSureColors.emerald,
      onPrimary: Colors.white,
      secondary: RideSureColors.mobility,
      onSecondary: Colors.white,
      surface: RideSureColors.surface,
      onSurface: RideSureColors.textPrimary,
      error: RideSureColors.emergency,
      onError: Colors.white,
    );

    final baseText = ThemeData.light().textTheme;
    final textTheme = GoogleFonts.plusJakartaSansTextTheme(baseText).apply(
      bodyColor: RideSureColors.textPrimary,
      displayColor: RideSureColors.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: RideSureColors.background,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: RideSureColors.surface,
        foregroundColor: RideSureColors.navy,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: RideSureColors.navy,
        ),
      ),
      cardTheme: CardThemeData(
        color: RideSureColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: RideSureColors.border),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: RideSureColors.background,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: RideSureColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: RideSureColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: RideSureColors.emerald,
            width: 1.5,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: RideSureColors.emerald,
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
          foregroundColor: RideSureColors.navy,
          side: const BorderSide(color: RideSureColors.border),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 68,
        backgroundColor: RideSureColors.surface,
        indicatorColor: RideSureColors.emeraldSoft,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return GoogleFonts.plusJakartaSans(
            fontSize: 11.5,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? RideSureColors.navy
                : RideSureColors.textSecondary,
          );
        }),
      ),
    );
  }
}
