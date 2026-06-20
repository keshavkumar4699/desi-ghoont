import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color surface = Color(0xFFFEF8F1);
  static const Color surfaceContainerLow = Color(0xFFF9F3EC);
  static const Color primary = Color(0xFF795738);
  static const Color primaryContainer = Color(0xFFFFD1A9);
  static const Color onPrimaryContainer = Color(0xFF7A5838);
  static const Color secondary = Color(0xFF386189);
  static const Color secondaryContainer = Color(0xFFA8D0FD);
  static const Color tertiary = Color(0xFF416920);
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);
  static const Color onSurface = Color(0xFF1D1B17);
  static const Color outline = Color(0xFF81756B);

  // Pastels for cards
  static const Color cardOrange = Color(0xFFFFD1A9); // Primary Container
  static const Color cardBlue = Color(0xFFCBE2FF); // Lighter Secondary
  static const Color cardGreen = Color(0xFFB9E88F); // Tertiary Container
  static const Color cardGray = Color(0xFFE7E2DB); // Surface Variant
}

class AppTheme {
  static ThemeData get theme {
    final baseTextTheme = GoogleFonts.plusJakartaSansTextTheme();

    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        surface: AppColors.surface,
        primary: AppColors.primary,
        primaryContainer: AppColors.primaryContainer,
        secondary: AppColors.secondary,
        secondaryContainer: AppColors.secondaryContainer,
        tertiary: AppColors.tertiary,
        error: AppColors.error,
        errorContainer: AppColors.errorContainer,
      ),
      scaffoldBackgroundColor: AppColors.surface,
      textTheme: baseTextTheme.copyWith(
        headlineMedium: GoogleFonts.plusJakartaSans(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.onSurface,
        ),
        headlineSmall: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
        bodyLarge: GoogleFonts.plusJakartaSans(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.onSurface,
        ),
        bodyMedium: GoogleFonts.plusJakartaSans(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.onSurface,
        ),
        labelSmall: GoogleFonts.plusJakartaSans(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.0, // approx 0.05em
          color: AppColors.onSurface,
        ),
      ),
    );
  }
}
