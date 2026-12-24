import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/di/injection.dart';
import 'core/l10n/gen/app_localizations.dart';
import 'core/preferences/preferences_cubit.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';

class DawrakApp extends StatefulWidget {
  const DawrakApp({super.key});

  @override
  State<DawrakApp> createState() => _DawrakAppState();
}

class _DawrakAppState extends State<DawrakApp> {
  late final GoRouter _router = createAppRouter(getIt<AuthCubit>());

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<PreferencesCubit>.value(value: getIt<PreferencesCubit>()),
        BlocProvider<AuthCubit>.value(value: getIt<AuthCubit>()),
      ],
      child: BlocBuilder<PreferencesCubit, PreferencesState>(
        builder: (context, preferences) {
          return MaterialApp.router(
            title: 'Dawrak',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(preferences.locale),
            darkTheme: AppTheme.dark(preferences.locale),
            themeMode: preferences.themeMode,
            locale: preferences.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            routerConfig: _router,
          );
        },
      ),
    );
  }
}
