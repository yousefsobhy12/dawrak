import 'package:material_ui/material_ui.dart';

/// Dawrak color tokens.
///
/// Light: Warm Minimal — warm cream background, solid clean cards,
/// deep green primary, a small amber accent, glass floating surfaces.
/// Dark: Soft Neutral — charcoal/grey surfaces with muted sage-green
/// accents only and a quiet solid navigation bar.
abstract final class AppColors {
  // Light
  static const Color lightBackground = Color(0xFFF3ECDD);
  static const Color lightSurface = Color(0xFFFFFBF2);
  static const Color lightSurfaceVariant = Color(0xFFEDE3CF);
  static const Color lightPrimary = Color(0xFF0B5D43);
  static const Color lightOnPrimary = Color(0xFFFFFBF2);
  static const Color lightText = Color(0xFF1B241E);
  static const Color lightMuted = Color(0xFF6F6A5C);
  static const Color lightOutline = Color(0xFFE0D5BE);
  static const Color lightNavSelected = Color(0xFFE9DEC9);
  static const Color lightError = Color(0xFFB3261E);

  // Dark
  static const Color darkBackground = Color(0xFF141414);
  static const Color darkSurface = Color(0xFF232323);
  static const Color darkSurfaceVariant = Color(0xFF2C2C2C);
  static const Color darkPrimary = Color(0xFF86BFA6);
  static const Color darkOnPrimary = Color(0xFF10231B);
  static const Color darkText = Color(0xFFF2F2EF);
  static const Color darkMuted = Color(0xFFA9A9A2);
  static const Color darkOutline = Color(0xFF383838);
  static const Color darkNavSelected = Color(0xFF123B2E);
  static const Color darkNavSelectedForeground = Color(0xFF93CDB2);
  static const Color darkError = Color(0xFFF2B8B5);

  /// Small amber accent (logo tick, rating stars, notification dot).
  static const Color amber = Color(0xFFE8912D);
}
