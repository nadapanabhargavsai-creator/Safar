// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Design tokens for SAFAR's premium dark-mode mobility interface.
class SafarColors {
  const SafarColors._();

  static const Color bgDeep = Color(0xFF0A0E12);
  static const Color bgSurface = Color(0xFF121820);
  static const Color bgElevated = Color(0xFF19222C);
  static const Color bgCardHover = Color(0xFF1F2A36);

  static const Color borderSubtle = Color(0xFF24303D);
  static const Color borderStrong = Color(0xFF334354);

  static const Color emerald = Color(0xFF10B981);
  static const Color emeraldBright = Color(0xFF34D399);
  static const Color emeraldDark = Color(0xFF059669);
  static const Color emeraldSoft = Color(0x1F10B981);

  static const Color amber = Color(0xFFF59E0B);
  static const Color coral = Color(0xFFEF4444);
  static const Color sky = Color(0xFF38BDF8);

  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);
}

/// Material 3 dark-mode theme builder for SAFAR.
class SafarTheme {
  const SafarTheme._();

  static const Color brandPrimary = SafarColors.emerald;
  static const Color brandAccent = SafarColors.emeraldBright;

  static ThemeData dark() {
    const colorScheme = ColorScheme.dark(
      primary: SafarColors.emerald,
      onPrimary: Color(0xFF042419),
      primaryContainer: Color(0xFF0B3B2D),
      onPrimaryContainer: SafarColors.emeraldBright,
      secondary: SafarColors.emeraldBright,
      onSecondary: Color(0xFF05291D),
      secondaryContainer: SafarColors.bgElevated,
      onSecondaryContainer: SafarColors.textPrimary,
      tertiary: SafarColors.sky,
      onTertiary: Color(0xFF072330),
      error: SafarColors.coral,
      onError: Colors.white,
      errorContainer: Color(0xFF3B1518),
      onErrorContainer: Color(0xFFFECACA),
      surface: SafarColors.bgDeep,
      onSurface: SafarColors.textPrimary,
      onSurfaceVariant: SafarColors.textSecondary,
      surfaceContainerLowest: SafarColors.bgDeep,
      surfaceContainerLow: SafarColors.bgSurface,
      surfaceContainer: SafarColors.bgElevated,
      surfaceContainerHigh: SafarColors.bgCardHover,
      outline: SafarColors.borderStrong,
      outlineVariant: SafarColors.borderSubtle,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: SafarColors.bgDeep,
      appBarTheme: const AppBarTheme(
        backgroundColor: SafarColors.bgDeep,
        foregroundColor: SafarColors.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: SafarColors.bgSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: SafarColors.borderSubtle),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: SafarColors.bgElevated,
        hintStyle: const TextStyle(color: SafarColors.textMuted),
        labelStyle: const TextStyle(color: SafarColors.textSecondary),
        prefixIconColor: SafarColors.textSecondary,
        suffixIconColor: SafarColors.textSecondary,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: SafarColors.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: SafarColors.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: SafarColors.emerald, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: SafarColors.coral),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: SafarColors.emerald,
          foregroundColor: const Color(0xFF032318),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            letterSpacing: 0.2,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: SafarColors.textPrimary,
          side: const BorderSide(color: SafarColors.borderStrong),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: SafarColors.bgElevated,
        selectedColor: SafarColors.emeraldSoft,
        side: const BorderSide(color: SafarColors.borderSubtle),
        labelStyle: const TextStyle(
          color: SafarColors.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: SafarColors.bgSurface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: SafarColors.emeraldSoft,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 11,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? SafarColors.emeraldBright
                : SafarColors.textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected
                ? SafarColors.emeraldBright
                : SafarColors.textSecondary,
            size: 22,
          );
        }),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: SafarColors.bgElevated,
        contentTextStyle: const TextStyle(color: SafarColors.textPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: SafarColors.borderStrong),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      dividerTheme: const DividerThemeData(
        color: SafarColors.borderSubtle,
        thickness: 1,
      ),
    );
  }
}
