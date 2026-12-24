import 'package:dawrak/core/theme/app_colors.dart';
import 'package:dawrak/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('light theme uses the warm cream and deep green tokens', () {
    final theme = AppTheme.light(const Locale('ar'));
    expect(theme.scaffoldBackgroundColor, AppColors.lightBackground);
    expect(theme.colorScheme.primary, AppColors.lightPrimary);
    expect(theme.textTheme.headlineMedium?.fontFamily, 'NotoKufiArabic');
    expect(theme.textTheme.bodyMedium?.fontFamily, 'IBMPlexSansArabic');
  });

  test('dark theme uses soft neutral tokens and sage accents', () {
    final theme = AppTheme.dark(const Locale('en'));
    expect(theme.scaffoldBackgroundColor, AppColors.darkBackground);
    expect(theme.colorScheme.primary, AppColors.darkPrimary);
    expect(theme.textTheme.bodyMedium?.fontFamily, 'BricolageGrotesque');
  });
}
