import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class PreferencesState extends Equatable {
  const PreferencesState({
    this.themeMode = ThemeMode.light,
    this.locale = const Locale('ar'),
  });

  final ThemeMode themeMode;
  final Locale locale;

  bool get isDark => themeMode == ThemeMode.dark;
  bool get isArabic => locale.languageCode == 'ar';

  PreferencesState copyWith({ThemeMode? themeMode, Locale? locale}) {
    return PreferencesState(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
    );
  }

  @override
  List<Object?> get props => [themeMode, locale];
}

/// Persists the user's theme mode and language choices.
///
/// Defaults match the approved design direction: Arabic (فصحى) and
/// the warm light theme.
final class PreferencesCubit extends Cubit<PreferencesState> {
  PreferencesCubit(this._preferences) : super(_initial(_preferences));

  static const String _themeKey = 'dawrak_theme_mode';
  static const String _localeKey = 'dawrak_locale';

  final SharedPreferences _preferences;

  static PreferencesState _initial(SharedPreferences preferences) {
    final theme = preferences.getString(_themeKey);
    final locale = preferences.getString(_localeKey);
    return PreferencesState(
      themeMode: theme == 'dark' ? ThemeMode.dark : ThemeMode.light,
      locale: Locale(locale == 'en' ? 'en' : 'ar'),
    );
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(state.copyWith(themeMode: mode));
    await _preferences.setString(
      _themeKey,
      mode == ThemeMode.dark ? 'dark' : 'light',
    );
  }

  Future<void> toggleTheme() {
    return setThemeMode(state.isDark ? ThemeMode.light : ThemeMode.dark);
  }

  Future<void> setLocale(Locale locale) async {
    emit(state.copyWith(locale: locale));
    await _preferences.setString(_localeKey, locale.languageCode);
  }

  Future<void> toggleLocale() {
    return setLocale(state.isArabic ? const Locale('en') : const Locale('ar'));
  }
}
