import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../l10n/gen/app_localizations.dart';
import '../preferences/preferences_cubit.dart';

/// Compact language and theme toggles shown on auth screens and in
/// the account tab.
class PreferenceToggles extends StatelessWidget {
  const PreferenceToggles({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return BlocBuilder<PreferencesCubit, PreferencesState>(
      builder: (context, state) {
        final cubit = context.read<PreferencesCubit>();
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ToggleButton(
              tooltip: l10n.language,
              onPressed: cubit.toggleLocale,
              child: Text(
                state.isArabic ? 'EN' : 'ع',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(width: 8),
            _ToggleButton(
              tooltip: l10n.theme,
              onPressed: cubit.toggleTheme,
              child: Icon(
                state.isDark
                    ? Icons.light_mode_outlined
                    : Icons.dark_mode_outlined,
                size: 20,
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ToggleButton extends StatelessWidget {
  const _ToggleButton({
    required this.tooltip,
    required this.onPressed,
    required this.child,
  });

  final String tooltip;
  final VoidCallback onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      shape: CircleBorder(side: BorderSide(color: theme.colorScheme.outline)),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: Tooltip(
          message: tooltip,
          child: SizedBox(width: 42, height: 42, child: Center(child: child)),
        ),
      ),
    );
  }
}
