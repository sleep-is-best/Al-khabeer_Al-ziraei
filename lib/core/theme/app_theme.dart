import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

/// Builds the professional Agricultural Expert theme (V3).
ThemeData buildAppTheme({
  required Brightness brightness,
  required Locale locale,
}) {
  final isDark = brightness == Brightness.dark;
  const latin = false; // Forced to Arabic-only typography
  final scheme = isDark ? _darkScheme : _lightScheme;
  
  final background = isDark ? AppColors.darkBackground : AppColors.background;
  final surface = isDark ? AppColors.darkSurface : AppColors.surface;
  final primaryText = isDark ? AppColors.darkTextPrimary : AppColors.textPrimary;
  final secondaryText = isDark ? AppColors.darkTextSecondary : AppColors.textSecondary;

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: background,
    textTheme: buildTextTheme(
      latin: latin,
      primary: primaryText,
      secondary: secondaryText,
    ),
    
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: primaryText,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: buildTextTheme(latin: latin, primary: primaryText, secondary: secondaryText)
          .titleMedium
          ?.copyWith(fontWeight: FontWeight.bold, fontSize: 20),
    ),

    cardTheme: CardThemeData(
      color: surface,
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.forestGreen,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 0,
        textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ).copyWith(
        elevation: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) return 0;
          return 2;
        }),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.forestGreen, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    ),

    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: surface,
      surfaceTintColor: Colors.transparent,
      indicatorColor: AppColors.forestGreen.withValues(alpha: 0.1),
      indicatorShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: AppColors.forestGreen, size: 26);
        }
        return IconThemeData(color: secondaryText, size: 24);
      }),
    ),

    dividerTheme: DividerThemeData(
      color: isDark ? AppColors.darkOutline : AppColors.outline,
      space: 1,
      thickness: 1,
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.deepForestGreen,
      contentTextStyle: TextStyle(
        color: isDark ? AppColors.darkTextPrimary : Colors.white,
        fontFamily: latin ? null : AppFonts.arabic,
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
    ),
  );
}

const ColorScheme _lightScheme = ColorScheme(
  brightness: Brightness.light,
  primary: AppColors.forestGreen,
  onPrimary: Colors.white,
  primaryContainer: Color(0xFFE8F1EC),
  onPrimaryContainer: AppColors.deepForestGreen,
  secondary: AppColors.naturalSage,
  onSecondary: Colors.white,
  tertiary: AppColors.goldenAccent,
  onTertiary: Colors.white,
  error: Color(0xFFB3261E),
  onError: Colors.white,
  surface: AppColors.pureWhite,
  onSurface: AppColors.charcoal,
  onSurfaceVariant: AppColors.secondaryText,
  outline: AppColors.outline,
);

const ColorScheme _darkScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: AppColors.darkPrimary,
  onPrimary: AppColors.darkBackground,
  primaryContainer: Color(0xFF22382B),
  onPrimaryContainer: Color(0xFFA3C9AE),
  secondary: Color(0xFFA3C9AE),
  onSecondary: AppColors.darkBackground,
  tertiary: AppColors.earthGold,
  onTertiary: Colors.white,
  error: Color(0xFFF2B8B5),
  onError: Color(0xFF601410),
  surface: AppColors.darkSurface,
  onSurface: AppColors.darkTextPrimary,
  onSurfaceVariant: AppColors.darkTextSecondary,
  outline: AppColors.darkOutline,
);
