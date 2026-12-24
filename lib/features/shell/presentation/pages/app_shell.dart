import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/gen/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_surface.dart';

/// App shell with the floating navigation bar: frosted glass in
/// light mode, quiet solid charcoal in dark mode. The selected tab
/// sits on a filled pill; its icon and label use the on-pill colors
/// (deep green on warm sand in light, sage on deep green in dark),
/// while unselected tabs use the muted color on the bar itself.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final destinations = <({IconData icon, String label, String keyName})>[
      (icon: Icons.home_outlined, label: l10n.home, keyName: 'nav-home'),
      (
        icon: Icons.calendar_month_outlined,
        label: l10n.myBookings,
        keyName: 'nav-bookings',
      ),
      (icon: Icons.person_outline, label: l10n.account, keyName: 'nav-account'),
    ];

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: GlassSurface(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                for (var i = 0; i < destinations.length; i++)
                  Expanded(
                    child: _NavItem(
                      key: ValueKey(destinations[i].keyName),
                      icon: destinations[i].icon,
                      label: destinations[i].label,
                      selected: navigationShell.currentIndex == i,
                      isDark: isDark,
                      onTap: () => navigationShell.goBranch(
                        i,
                        initialLocation: i == navigationShell.currentIndex,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.isDark,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pillColor = isDark
        ? AppColors.darkNavSelected
        : AppColors.lightNavSelected;
    final selectedForeground = isDark
        ? AppColors.darkNavSelectedForeground
        : AppColors.lightPrimary;
    final unselectedForeground = isDark
        ? AppColors.darkMuted
        : AppColors.lightMuted;
    final foreground = selected ? selectedForeground : unselectedForeground;

    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          color: selected ? pillColor : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 23, color: foreground),
            const SizedBox(height: 3),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium?.copyWith(
                color: foreground,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
