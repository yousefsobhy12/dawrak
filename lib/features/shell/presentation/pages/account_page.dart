import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/l10n/gen/app_localizations.dart';
import '../../../../core/preferences/preferences_cubit.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';

/// Account tab: identity, language and appearance choices, sign out.
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
        children: [
          Text(l10n.account, style: theme.textTheme.headlineMedium),
          const SizedBox(height: 24),
          BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              final user = state.user;
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: theme.colorScheme.primary,
                        child: Icon(
                          Icons.person_outline,
                          color: theme.colorScheme.onPrimary,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user?.displayName ?? l10n.guestName,
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              user == null
                                  ? l10n.guestMode
                                  : l10n.signedInAs(user.email),
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          BlocBuilder<PreferencesCubit, PreferencesState>(
            builder: (context, state) {
              final cubit = context.read<PreferencesCubit>();
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(l10n.language, style: theme.textTheme.titleMedium),
                      const SizedBox(height: 12),
                      SegmentedButton<String>(
                        segments: [
                          ButtonSegment(value: 'ar', label: Text(l10n.arabic)),
                          ButtonSegment(value: 'en', label: Text(l10n.english)),
                        ],
                        selected: {state.locale.languageCode},
                        onSelectionChanged: (selection) {
                          cubit.setLocale(Locale(selection.first));
                        },
                      ),
                      const SizedBox(height: 24),
                      Text(l10n.theme, style: theme.textTheme.titleMedium),
                      const SizedBox(height: 12),
                      SegmentedButton<ThemeMode>(
                        segments: [
                          ButtonSegment(
                            value: ThemeMode.light,
                            label: Text(l10n.lightTheme),
                            icon: const Icon(Icons.light_mode_outlined),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            label: Text(l10n.darkTheme),
                            icon: const Icon(Icons.dark_mode_outlined),
                          ),
                        ],
                        selected: {state.themeMode},
                        onSelectionChanged: (selection) {
                          cubit.setThemeMode(selection.first);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              final cubit = context.read<AuthCubit>();
              if (state.status == AuthStatus.guest) {
                return OutlinedButton.icon(
                  onPressed: cubit.exitGuest,
                  icon: const Icon(Icons.login_outlined),
                  label: Text(l10n.signIn),
                );
              }
              return OutlinedButton.icon(
                onPressed: cubit.signOut,
                icon: const Icon(Icons.logout_outlined),
                label: Text(l10n.signOut),
                style: OutlinedButton.styleFrom(
                  foregroundColor: theme.colorScheme.error,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
