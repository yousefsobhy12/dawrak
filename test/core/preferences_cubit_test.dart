import 'package:dawrak/core/preferences/preferences_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('defaults to Arabic and the warm light theme', () async {
    SharedPreferences.setMockInitialValues({});
    final cubit = PreferencesCubit(await SharedPreferences.getInstance());
    expect(cubit.state.locale, const Locale('ar'));
    expect(cubit.state.themeMode, ThemeMode.light);
    await cubit.close();
  });

  test('persists theme and language choices', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final cubit = PreferencesCubit(preferences);
    await cubit.setThemeMode(ThemeMode.dark);
    await cubit.setLocale(const Locale('en'));

    final restored = PreferencesCubit(preferences);
    expect(restored.state.themeMode, ThemeMode.dark);
    expect(restored.state.locale, const Locale('en'));
    await cubit.close();
    await restored.close();
  });
}
