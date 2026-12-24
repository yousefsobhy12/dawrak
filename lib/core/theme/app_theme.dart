import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Dawrak themes, built per locale so the hybrid typography applies:
/// Noto Kufi Arabic for Arabic headings and buttons, IBM Plex Sans
/// Arabic for Arabic body text, Bricolage Grotesque for English and
/// for Latin digits inside Arabic text (via font fallback).
abstract final class AppTheme {
  static const String kufi = 'NotoKufiArabic';
  static const String plexArabic = 'IBMPlexSansArabic';
  static const String bricolage = 'BricolageGrotesque';

  static ThemeData light(Locale locale) =>
      _build(locale: locale, brightness: Brightness.light);

  static ThemeData dark(Locale locale) =>
      _build(locale: locale, brightness: Brightness.dark);

  static ThemeData _build({
    required Locale locale,
    required Brightness brightness,
  }) {
    final isDark = brightness == Brightness.dark;
    final isArabic = locale.languageCode == 'ar';

    final background = isDark
        ? AppColors.darkBackground
        : AppColors.lightBackground;
    final surface = isDark ? AppColors.darkSurface : AppColors.lightSurface;
    final surfaceVariant = isDark
        ? AppColors.darkSurfaceVariant
        : AppColors.lightSurfaceVariant;
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final onPrimary = isDark
        ? AppColors.darkOnPrimary
        : AppColors.lightOnPrimary;
    final text = isDark ? AppColors.darkText : AppColors.lightText;
    final muted = isDark ? AppColors.darkMuted : AppColors.lightMuted;
    final outline = isDark ? AppColors.darkOutline : AppColors.lightOutline;
    final error = isDark ? AppColors.darkError : AppColors.lightError;

    final headingFamily = isArabic ? kufi : bricolage;
    final bodyFamily = isArabic ? plexArabic : bricolage;
    // Latin digits and English words inside Arabic text use Bricolage;
    // Arabic words inside English text fall back to IBM Plex Sans Arabic.
    final headingFallback = isArabic
        ? const [bricolage]
        : const [kufi, plexArabic];
    final bodyFallback = isArabic ? const [bricolage] : const [plexArabic];

    TextStyle heading(double size, FontWeight weight) => TextStyle(
      fontFamily: headingFamily,
      fontFamilyFallback: headingFallback,
      fontSize: size,
      fontWeight: weight,
      color: text,
      height: 1.25,
    );

    TextStyle body(double size, FontWeight weight, [Color? color]) => TextStyle(
      fontFamily: bodyFamily,
      fontFamilyFallback: bodyFallback,
      fontSize: size,
      fontWeight: weight,
      color: color ?? text,
      height: 1.45,
    );

    final textTheme = TextTheme(
      displaySmall: heading(34, FontWeight.w700),
      headlineMedium: heading(27, FontWeight.w700),
      headlineSmall: heading(22, FontWeight.w600),
      titleLarge: heading(19, FontWeight.w600),
      titleMedium: heading(16, FontWeight.w600),
      titleSmall: heading(14, FontWeight.w600),
      bodyLarge: body(16, FontWeight.w400),
      bodyMedium: body(14.5, FontWeight.w400),
      bodySmall: body(12.5, FontWeight.w400, muted),
      labelLarge: TextStyle(
        fontFamily: headingFamily,
        fontFamilyFallback: headingFallback,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: text,
      ),
      labelMedium: body(13, FontWeight.w500),
      labelSmall: body(11.5, FontWeight.w500, muted),
    );

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: onPrimary,
      primaryContainer: isDark
          ? AppColors.darkNavSelected
          : AppColors.lightNavSelected,
      onPrimaryContainer: isDark
          ? AppColors.darkNavSelectedForeground
          : AppColors.lightPrimary,
      secondary: primary,
      onSecondary: onPrimary,
      secondaryContainer: surfaceVariant,
      onSecondaryContainer: text,
      tertiary: AppColors.amber,
      onTertiary: const Color(0xFF2A1A05),
      error: error,
      onError: isDark ? const Color(0xFF601410) : Colors.white,
      surface: surface,
      onSurface: text,
      onSurfaceVariant: muted,
      outline: outline,
      outlineVariant: outline,
      surfaceContainerLowest: background,
      surfaceContainerLow: surface,
      surfaceContainer: surface,
      surfaceContainerHigh: surfaceVariant,
      surfaceContainerHighest: surfaceVariant,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      textTheme: textTheme,
      fontFamily: bodyFamily,
      fontFamilyFallback: bodyFallback,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: heading(19, FontWeight.w600),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: outline),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          minimumSize: const Size.fromHeight(56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          textStyle: TextStyle(
            fontFamily: headingFamily,
            fontFamilyFallback: headingFallback,
            fontSize: 16.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          minimumSize: const Size.fromHeight(56),
          side: BorderSide(color: outline, width: 1.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          textStyle: TextStyle(
            fontFamily: headingFamily,
            fontFamilyFallback: headingFallback,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          textStyle: TextStyle(
            fontFamily: headingFamily,
            fontFamilyFallback: headingFallback,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        hintStyle: body(15, FontWeight.w400, muted),
        labelStyle: body(15, FontWeight.w500, muted),
        floatingLabelStyle: body(14, FontWeight.w600, primary),
        errorStyle: body(12.5, FontWeight.w500, error),
        prefixIconColor: muted,
        suffixIconColor: muted,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primary, width: 1.8),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: error, width: 1.8),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark
            ? AppColors.darkSurfaceVariant
            : AppColors.lightText,
        contentTextStyle: body(
          14.5,
          FontWeight.w500,
          isDark ? AppColors.darkText : AppColors.lightSurface,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      dividerTheme: DividerThemeData(color: outline, thickness: 1),
      iconTheme: IconThemeData(color: text),
    );
  }
}
