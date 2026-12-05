import 'package:flutter/material.dart';

abstract final class AppFonts {
  static const String latin = 'Manrope';
  static const String arabic = 'IBMPlexSansArabic';
}

/// Type scale mapped onto Material roles:
/// displaySmall = display, headlineMedium = page heading,
/// titleMedium = section heading, bodyLarge = body,
/// bodyMedium = secondary description, labelLarge = labels,
/// bodySmall = captions.
///
/// Negative letter-spacing is applied to Latin text only. Arabic letters
/// join, and tightening them hurts legibility.
TextTheme buildTextTheme({
  required bool latin,
  required Color primary,
  required Color secondary,
}) {
  final family = latin ? AppFonts.latin : AppFonts.arabic;
  final fallback = [latin ? AppFonts.arabic : AppFonts.latin];
  final tracking = latin ? -0.3 : 0.0;

  TextStyle style(
    double size,
    FontWeight weight,
    double height,
    Color color, {
    double spacing = 0,
  }) {
    return TextStyle(
      fontFamily: family,
      fontFamilyFallback: fallback,
      fontSize: size,
      fontWeight: weight,
      height: height,
      color: color,
      letterSpacing: spacing,
    );
  }

  return TextTheme(
    displaySmall: style(32, FontWeight.w700, 1.2, primary, spacing: tracking),
    headlineMedium: style(24, FontWeight.w700, 1.25, primary, spacing: tracking),
    titleMedium: style(18, FontWeight.w600, 1.35, primary),
    bodyLarge: style(16, FontWeight.w400, 1.5, primary),
    bodyMedium: style(14, FontWeight.w400, 1.5, secondary),
    labelLarge: style(15, FontWeight.w600, 1.3, primary),
    bodySmall: style(12, FontWeight.w500, 1.4, secondary),
  );
}
