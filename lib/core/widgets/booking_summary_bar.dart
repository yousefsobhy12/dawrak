import 'package:material_ui/material_ui.dart';

import 'glass_surface.dart';
import 'primary_button.dart';

/// Floating booking summary bar (glass in light mode, quiet solid in
/// dark mode), ready for the booking flow in a later session.
class BookingSummaryBar extends StatelessWidget {
  const BookingSummaryBar({
    super.key,
    required this.title,
    required this.subtitle,
    required this.totalLabel,
    required this.totalValue,
    required this.actionLabel,
    required this.onAction,
    this.isLoading = false,
  });

  final String title;
  final String subtitle;
  final String totalLabel;
  final String totalValue;
  final String actionLabel;
  final VoidCallback? onAction;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlassSurface(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(subtitle, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    totalValue,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  Text(totalLabel, style: theme.textTheme.bodySmall),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          PrimaryButton(
            label: actionLabel,
            onPressed: onAction,
            isLoading: isLoading,
          ),
        ],
      ),
    );
  }
}
