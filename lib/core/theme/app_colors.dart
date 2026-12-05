import 'package:flutter/material.dart';

/// Professional Agricultural Expert Palette (V3)
/// Based on 60/30/10 Rule:
/// - 60% Neutral/Background (Cream, Warm White)
/// - 30% Primary/Secondary (Forest, Botanical, Fresh Greens)
/// - 10% Accent (Earth Gold, Soil Brown)
abstract final class AppColors {
  // --- Core Palette ---
  static const Color forestGreen = Color(0xFF2E7D52);
  static const Color deepForestGreen = Color(0xFF174A35);
  static const Color naturalSage = Color(0xFF79A88A);
  static const Color softBackground = Color(0xFFF5F8F4);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color goldenAccent = Color(0xFFD9A441);
  static const Color charcoal = Color(0xFF26332C);
  static const Color secondaryText = Color(0xFF718078);

  // --- UI Compatibility Aliases ---
  static const Color botanicalGreen = forestGreen;
  static const Color earthGold = goldenAccent;
  static const Color cream = Color(0xFFFDFCF5);
  static const Color warmWhite = Color(0xFFF5F7F2);

  // --- Theme Mapping: Light ---
  static const Color primary = forestGreen;
  static const Color primaryVariant = deepForestGreen;
  static const Color secondary = naturalSage;
  static const Color background = softBackground;
  static const Color surface = pureWhite;
  static const Color accent = goldenAccent;
  static const Color textPrimary = charcoal;
  static const Color textSecondary = secondaryText;
  static const Color outline = Color(0xFFDDE5E0);

  // --- Theme Mapping: Dark ---
  static const Color darkBackground = Color(0xFF101A15);
  static const Color darkSurface = Color(0xFF1A2820);
  static const Color darkPrimary = Color(0xFF79B991);
  static const Color darkSecondary = Color(0xFF79A88A); // Using sage for secondary in dark
  static const Color darkTextPrimary = Color(0xFFEDF4EE);
  static const Color darkTextSecondary = Color(0xFFA7B5AA);
  static const Color darkOutline = Color(0xFF2C3D33);

  // --- Gradients ---
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [forestGreen, deepForestGreen],
  );

  static const LinearGradient surfaceGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [pureWhite, softBackground],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [goldenAccent, Color(0xFFB8862D)],
  );
}
