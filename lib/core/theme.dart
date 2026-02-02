import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Premium Dark Backgrounds
  static const Color background = Color(0xFF0F0E13); // Very deep purple-black
  static const Color surface = Color(0xFF1D1C24);
  
  // Soft Gradients (Restored)
  static const Color gradientStart = Color(0xFFE0C3FC); // Soft Lavender
  static const Color gradientEnd = Color(0xFF8EC5FC); // Soft Blue
  
  // Accents
  static const Color primary = Color(0xFFD0BCFF); // Soft Purple
  static const Color secondary = Color(0xFFCCC2DC); // Muted Lavender
  static const Color accent = Color(0xFFF472B6); // Pink Accent
  
  // Text (Dark Mode)
  static const Color textPrimary = Color(0xFFFDFDFD);
  static const Color textSecondary = Color(0xFFE2E2E2);
  static const Color textTertiary = Color(0xFFAAAAAA);

  // Light Theme Colors
  static const Color lightBackground = Color(0xFFF2F2F7); // iOS Light Gray
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightTextPrimary = Color(0xFF000000);
  static const Color lightTextSecondary = Color(0xFF3C3C43); // iOS Gray Text

  // Glass Effect
  static Color glassBorder = Colors.white.withOpacity(0.2);
  static Color glassBackground = Colors.white.withOpacity(0.08);

  static Color lightGlassBorder = Colors.black.withOpacity(0.1);
  static Color lightGlassBackground = Colors.white.withOpacity(0.6);

  // Legacy/Compatibility
  static const Color surfaceLight = Color(0xFF2A2931);
  static const Color error = Color(0xFFFFB4AB);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.primary,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        onPrimary: AppColors.background,
        onSecondary: AppColors.background,
        onSurface: AppColors.textPrimary,
      ),
      textTheme: _buildTextTheme(AppColors.textPrimary, AppColors.textSecondary),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBackground,
      primaryColor: AppColors.gradientStart, // Use gradient start as primary in light
      colorScheme: const ColorScheme.light(
        primary: AppColors.gradientStart,
        secondary: AppColors.gradientEnd,
        surface: AppColors.lightSurface,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.lightTextPrimary,
      ),
      textTheme: _buildTextTheme(AppColors.lightTextPrimary, AppColors.lightTextSecondary),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
    );
  }

  static TextTheme _buildTextTheme(Color primary, Color secondary) {
    return TextTheme(
      displayLarge: GoogleFonts.outfit(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: primary,
        letterSpacing: -0.5,
      ),
      displayMedium: GoogleFonts.playfairDisplay(
        fontSize: 32,
        fontWeight: FontWeight.normal,
        color: primary,
      ),
      bodyLarge: GoogleFonts.outfit(
        fontSize: 18,
        color: primary,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: GoogleFonts.outfit(
        fontSize: 16,
        color: secondary,
        fontWeight: FontWeight.w300,
      ),
      titleLarge: GoogleFonts.outfit(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        color: primary,
      ),
    );
  }
}
