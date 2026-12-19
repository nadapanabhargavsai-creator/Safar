// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens for SAFAR's clean, mobile-first dark interface.
class SafarColors {
  const SafarColors._();

  static const Color outerBackdrop = Color(0xFF07090C);
  static const Color bgDeep = Color(0xFF0E1116);
  static const Color bgSurface = Color(0xFF171B22);
  static const Color bgElevated = Color(0xFF1D222B);
  static const Color bgCardHover = Color(0xFF212731);

  static const Color borderSubtle = Color(0xFF232A33);
  static const Color borderStrong = Color(0xFF2E3743);

  /// Single primary accent (#22C55E).
  static const Color emerald = Color(0xFF22C55E);
  static const Color emeraldBright = Color(0xFF22C55E);
  static const Color emeraldDark = Color(0xFF16A34A);
  static const Color emeraldSoft = Color(0x1F22C55E);

  /// Reserved strictly for the user's live GPS blue dot on the map.
  static const Color userLocationBlue = Color(0xFF3B82F6);

  /// Kept as muted/single-accent aliases to preserve single-accent simplicity.
  static const Color sky = Color(0xFF8B94A3);
  static const Color amber = Color(0xFF8B94A3);
  static const Color coral = Color(0xFFEF4444);

  static const Color textPrimary = Color(0xFFF3F4F6);
  static const Color textSecondary = Color(0xFF8B94A3);
  static const Color textMuted = Color(0xFF8B94A3);
}

/// Material 3 dark-mode theme builder for SAFAR using Inter and 8px spacing.
class SafarTheme {
  const SafarTheme._();

  static const Color brandPrimary = SafarColors.emerald;
  static const Color brandAccent = SafarColors.emerald;

  static ThemeData dark({bool useGoogleFonts = true}) {
    const colorScheme = ColorScheme.dark(
      primary: SafarColors.emerald,
      onPrimary: Color(0xFF041C0E),
      primaryContainer: SafarColors.emeraldSoft,
      onPrimaryContainer: SafarColors.emerald,
      secondary: SafarColors.emerald,
      onSecondary: Color(0xFF041C0E),
      secondaryContainer: SafarColors.bgElevated,
      onSecondaryContainer: SafarColors.textPrimary,
      tertiary: SafarColors.textSecondary,
      onTertiary: SafarColors.bgDeep,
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

    final baseText = ThemeData.dark().textTheme;
    final interText = useGoogleFonts
        ? GoogleFonts.interTextTheme(baseText)
        : baseText;

    final textTheme = interText.copyWith(
      headlineSmall: interText.headlineSmall?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: SafarColors.textPrimary,
        letterSpacing: -0.3,
      ),
      titleLarge: interText.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: SafarColors.textPrimary,
        letterSpacing: -0.2,
      ),
      titleMedium: interText.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: SafarColors.textPrimary,
      ),
      titleSmall: interText.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: SafarColors.textPrimary,
      ),
      bodyLarge: interText.bodyLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: SafarColors.textPrimary,
      ),
      bodyMedium: interText.bodyMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: SafarColors.textPrimary,
      ),
      bodySmall: interText.bodySmall?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: SafarColors.textMuted,
      ),
      labelLarge: interText.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: SafarColors.textPrimary,
      ),
      labelSmall: interText.labelSmall?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: SafarColors.textMuted,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: SafarColors.bgDeep,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: SafarColors.bgDeep,
        foregroundColor: SafarColors.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: SafarColors.bgSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: SafarColors.borderSubtle, width: 1),
        ),
      ),
      iconTheme: const IconThemeData(
        color: SafarColors.textSecondary,
        size: 18,
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(44, 44),
          tapTargetSize: MaterialTapTargetSize.padded,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: SafarColors.bgSurface,
        hintStyle: const TextStyle(color: SafarColors.textMuted, fontSize: 14),
        labelStyle: const TextStyle(color: SafarColors.textMuted, fontSize: 13),
        prefixIconColor: SafarColors.textMuted,
        suffixIconColor: SafarColors.textMuted,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: SafarColors.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: SafarColors.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: SafarColors.emerald, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: SafarColors.coral),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: SafarColors.emerald,
          foregroundColor: const Color(0xFF041C0E),
          minimumSize: const Size(44, 44),
          elevation: 0,
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: SafarColors.textPrimary,
          minimumSize: const Size(44, 44),
          side: const BorderSide(color: SafarColors.borderSubtle),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: SafarColors.emerald,
          minimumSize: const Size(44, 44),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: SafarColors.bgSurface,
        selectedColor: SafarColors.emeraldSoft,
        side: const BorderSide(color: SafarColors.borderSubtle),
        labelStyle: const TextStyle(
          color: SafarColors.textMuted,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 64,
        backgroundColor: SafarColors.bgSurface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected
                ? SafarColors.emerald
                : SafarColors.textMuted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected
                ? SafarColors.emerald
                : SafarColors.textMuted,
            size: 20,
          );
        }),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: SafarColors.bgElevated,
        contentTextStyle: const TextStyle(
          color: SafarColors.textPrimary,
          fontSize: 13,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: SafarColors.borderSubtle),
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
