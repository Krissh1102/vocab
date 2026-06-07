import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // Brand colors
  static const Color _primary = Color(0xFF2D6A4F);
  static const Color _primaryLight = Color(0xFF52B788);
  static const Color _accent = Color(0xFFD4A017);
  static const Color _surface = Color(0xFFF8F5F0);
  static const Color _surfaceDark = Color(0xFF1A1A2E);
  static const Color _cardLight = Color(0xFFFFFFFF);
  static const Color _cardDark = Color(0xFF252540);
  static const Color _errorColor = Color(0xFFE63946);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _primary,
          primary: _primary,
          secondary: _accent,
          surface: _surface,
          error: _errorColor,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: _surface,
        textTheme: GoogleFonts.dmSansTextTheme().copyWith(
          displayLarge: GoogleFonts.playfairDisplay(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1A1A2E),
            letterSpacing: -0.5,
          ),
          titleLarge: GoogleFonts.playfairDisplay(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1A1A2E),
          ),
          titleMedium: GoogleFonts.dmSans(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1A1A2E),
          ),
          bodyMedium: GoogleFonts.dmSans(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF4A4A6A),
          ),
          labelLarge: GoogleFonts.dmSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        cardTheme: CardThemeData(
          color: _cardLight,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: _surface,
          elevation: 0,
          scrolledUnderElevation: 0,
          titleTextStyle: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1A1A2E),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: _primary,
          foregroundColor: Colors.white,
          elevation: 4,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF0EDE8),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: _primary, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: _errorColor, width: 1.5),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: _errorColor, width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          labelStyle: GoogleFonts.dmSans(
            color: const Color(0xFF7A7A9A),
            fontSize: 14,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: _primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: GoogleFonts.dmSans(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
            elevation: 0,
          ),
        ),
        extensions: const [
          AppColors(
            primaryGreen: _primary,
            primaryLightGreen: _primaryLight,
            accentGold: _accent,
            cardBackground: _cardLight,
            tagBackground: Color(0xFFEBF5F0),
          ),
        ],
      );

  static ThemeData get dark => light.copyWith(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: _surfaceDark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _primaryLight,
          primary: _primaryLight,
          secondary: _accent,
          surface: _surfaceDark,
          error: _errorColor,
          brightness: Brightness.dark,
        ),
        cardTheme: CardThemeData(
          color: _cardDark,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: _surfaceDark,
          elevation: 0,
          scrolledUnderElevation: 0,
          titleTextStyle: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        extensions: const [
          AppColors(
            primaryGreen: _primaryLight,
            primaryLightGreen: _primaryLight,
            accentGold: _accent,
            cardBackground: _cardDark,
            tagBackground: Color(0xFF1E3A2F),
          ),
        ],
      );
}

// Custom theme extension for app-specific colors
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primaryGreen,
    required this.primaryLightGreen,
    required this.accentGold,
    required this.cardBackground,
    required this.tagBackground,
  });

  final Color primaryGreen;
  final Color primaryLightGreen;
  final Color accentGold;
  final Color cardBackground;
  final Color tagBackground;

  @override
  AppColors copyWith({
    Color? primaryGreen,
    Color? primaryLightGreen,
    Color? accentGold,
    Color? cardBackground,
    Color? tagBackground,
  }) {
    return AppColors(
      primaryGreen: primaryGreen ?? this.primaryGreen,
      primaryLightGreen: primaryLightGreen ?? this.primaryLightGreen,
      accentGold: accentGold ?? this.accentGold,
      cardBackground: cardBackground ?? this.cardBackground,
      tagBackground: tagBackground ?? this.tagBackground,
    );
  }

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    return AppColors(
      primaryGreen: Color.lerp(primaryGreen, other.primaryGreen, t)!,
      primaryLightGreen:
          Color.lerp(primaryLightGreen, other.primaryLightGreen, t)!,
      accentGold: Color.lerp(accentGold, other.accentGold, t)!,
      cardBackground: Color.lerp(cardBackground, other.cardBackground, t)!,
      tagBackground: Color.lerp(tagBackground, other.tagBackground, t)!,
    );
  }
}
