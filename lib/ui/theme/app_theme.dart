import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralised design system for the portfolio.
///
/// Brand palette is a refined teal→cyan with warm/violet accents used to
/// colour-code skills and project categories. Typography pairs Poppins
/// (display / headings) with Inter (body) for a modern, professional feel.
class AppTheme {
  AppTheme._();

  // ── Brand colours ─────────────────────────────────────────────────────
  static const brandLight = Color(0xFF0E7490); // cyan-700
  static const brandDark = Color(0xFF22D3EE); // cyan-400
  static const accentViolet = Color(0xFF7C3AED);
  static const accentAmber = Color(0xFFF59E0B);

  static const _lightBg = Color(0xFFF7FAFC);
  static const _darkBg = Color(0xFF0B1120);
  static const _darkSurface = Color(0xFF111a2e);

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final seed = isDark ? brandDark : brandLight;

    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
      primary: seed,
      secondary: accentViolet,
      tertiary: accentAmber,
    );

    final baseText = isDark ? Typography.whiteMountainView : Typography.blackMountainView;
    final bodyFont = GoogleFonts.interTextTheme(baseText);
    final displayFont = GoogleFonts.poppins();

    final textTheme = bodyFont.copyWith(
      displayLarge: displayFont.copyWith(
          fontWeight: FontWeight.w800, letterSpacing: -1.0, height: 1.08),
      displaySmall: displayFont.copyWith(
          fontWeight: FontWeight.w800, letterSpacing: -0.5, height: 1.12),
      headlineMedium: displayFont.copyWith(
          fontWeight: FontWeight.w700, height: 1.2, letterSpacing: -0.3),
      headlineSmall: displayFont.copyWith(
          fontWeight: FontWeight.w700, letterSpacing: -0.3),
      titleLarge: displayFont.copyWith(fontWeight: FontWeight.w600),
      titleMedium: displayFont.copyWith(fontWeight: FontWeight.w600),
      bodyLarge: bodyFont.bodyLarge?.copyWith(height: 1.7),
      bodyMedium: bodyFont.bodyMedium?.copyWith(height: 1.65),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: isDark ? _darkBg : _lightBg,
      canvasColor: isDark ? _darkBg : _lightBg,
      textTheme: textTheme,
      dividerColor: (isDark ? Colors.white : Colors.black).withOpacity(0.12),
      cardTheme: CardThemeData(
        elevation: 0,
        color: isDark ? _darkSurface : Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          textStyle: displayFont.copyWith(
              fontWeight: FontWeight.w600, fontSize: 14),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          side: BorderSide(color: scheme.primary.withOpacity(0.5)),
          textStyle: displayFont.copyWith(
              fontWeight: FontWeight.w600, fontSize: 14),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outline.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outline.withOpacity(0.25)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.primary, width: 1.6),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
