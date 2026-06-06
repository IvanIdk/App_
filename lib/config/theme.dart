/// Tema visual de la app derivado de [personalizacion.dart].
library;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'flashcard_study_theme.dart';
import 'personalizacion.dart';

/// Convierte hex sin # a [Color].
Color colorFromHex(String hex) {
  final buffer = StringBuffer('FF');
  buffer.write(hex.replaceFirst('#', ''));
  return Color(int.parse(buffer.toString(), radix: 16));
}

TextTheme _buildTextTheme(Brightness brightness) {
  final base = brightness == Brightness.light
      ? ThemeData.light().textTheme
      : ThemeData.dark().textTheme;
  return GoogleFonts.plusJakartaSansTextTheme(base).copyWith(
    headlineLarge: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800, letterSpacing: -1),
    headlineMedium: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700, letterSpacing: -0.5),
    titleLarge: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700),
    titleMedium: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600),
    labelLarge: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600),
  );
}

ThemeData _baseTheme(Brightness brightness) {
  final primary = colorFromHex(kColorPrimario);
  final accent = colorFromHex(kColorAcento);
  final isLight = brightness == Brightness.light;

  final colorScheme = ColorScheme.fromSeed(
    seedColor: primary,
    primary: primary,
    secondary: accent,
    surface: isLight ? const Color(0xFFF8F7FC) : const Color(0xFF121018),
    brightness: brightness,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: colorScheme.surface,
    textTheme: _buildTextTheme(brightness),
    appBarTheme: AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: isLight ? colorScheme.onSurface : Colors.white,
      centerTitle: false,
      titleTextStyle: GoogleFonts.plusJakartaSans(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: isLight ? colorScheme.onSurface : Colors.white,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      elevation: 0,
      height: 72,
      backgroundColor: isLight ? Colors.white : colorScheme.surfaceContainerHighest,
      indicatorColor: primary.withValues(alpha: 0.15),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return GoogleFonts.plusJakartaSans(
          fontSize: 12,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        );
      }),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: isLight ? Colors.white : colorScheme.surfaceContainerHigh,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        side: BorderSide(color: primary.withValues(alpha: 0.35)),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primary,
      foregroundColor: Colors.white,
      elevation: 4,
      extendedPadding: const EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: colorScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: primary, width: 2),
      ),
      filled: true,
      fillColor: isLight ? Colors.white : colorScheme.surfaceContainerHighest,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),
    dividerTheme: DividerThemeData(
      color: colorScheme.outlineVariant.withValues(alpha: 0.5),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    extensions: [
      isLight ? FlashcardStudyTheme.light : FlashcardStudyTheme.dark,
    ],
  );
}

/// Tema claro con colores personalizados para Ana.
ThemeData buildAppTheme() => _baseTheme(Brightness.light);

/// Tema oscuro opcional.
ThemeData buildAppDarkTheme() => _baseTheme(Brightness.dark);
