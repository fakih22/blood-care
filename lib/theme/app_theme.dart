import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: Color(0xFFaf101a),
        onPrimary: Color(0xFFffffff),
        primaryContainer: Color(0xFFd32f2f),
        onPrimaryContainer: Color(0xFFfff2f0),
        secondary: Color(0xFF5d5f5f),
        onSecondary: Color(0xFFffffff),
        secondaryContainer: Color(0xFFdfe0e0),
        onSecondaryContainer: Color(0xFF616363),
        tertiary: Color(0xFF0058a2),
        onTertiary: Color(0xFFffffff),
        tertiaryContainer: Color(0xFF0770cc),
        onTertiaryContainer: Color(0xFFf0f4ff),
        error: Color(0xFFba1a1a),
        onError: Color(0xFFffffff),
        errorContainer: Color(0xFFffdad6),
        onErrorContainer: Color(0xFF93000a),
        surface: Color(0xFFfbf9f8),
        onSurface: Color(0xFF1b1c1c),
        surfaceContainerHighest: Color(0xFFe4e2e1),
        onSurfaceVariant: Color(0xFF5b403d),
        outline: Color(0xFF8f6f6c),
        outlineVariant: Color(0xFFe4beba),
      ),
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(fontSize: 32, height: 40/32, letterSpacing: -0.02, fontWeight: FontWeight.w700),
        headlineLarge: GoogleFonts.inter(fontSize: 28, height: 34/28, fontWeight: FontWeight.w700),
        headlineMedium: GoogleFonts.inter(fontSize: 24, height: 32/24, letterSpacing: -0.01, fontWeight: FontWeight.w600),
        headlineSmall: GoogleFonts.inter(fontSize: 20, height: 28/20, fontWeight: FontWeight.w600),
        bodyLarge: GoogleFonts.inter(fontSize: 16, height: 24/16, fontWeight: FontWeight.w400),
        bodyMedium: GoogleFonts.inter(fontSize: 14, height: 20/14, fontWeight: FontWeight.w400),
        labelMedium: GoogleFonts.inter(fontSize: 12, height: 16/12, letterSpacing: 0.05, fontWeight: FontWeight.w600),
      ),
      scaffoldBackgroundColor: const Color(0xFFfbf9f8),
    );
  }
}
