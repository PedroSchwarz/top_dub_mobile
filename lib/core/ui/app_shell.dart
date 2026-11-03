import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/breakpoints.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// Top-level navigation: a bottom NavigationBar on narrow windows and a
/// NavigationRail on wider ones. Decided from the available width only.
class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  void _goBranch(int index) => navigationShell.goBranch(
    index,
    // Tapping the active tab returns to its first page.
    initialLocation: index == navigationShell.currentIndex,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final destinations = [
      (icon: Icons.home_outlined, selected: Icons.home_rounded, label: l10n.navHome),
      (icon: Icons.apartment_outlined, selected: Icons.apartment_rounded, label: l10n.navRentals),
      (icon: Icons.work_outline_rounded, selected: Icons.work_rounded, label: l10n.navJobs),
      (icon: Icons.newspaper_outlined, selected: Icons.newspaper_rounded, label: l10n.navNews),
      (icon: Icons.explore_outlined, selected: Icons.explore_rounded, label: l10n.navPlaces),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < Breakpoints.medium) {
          return Scaffold(
            body: navigationShell,
            bottomNavigationBar: DecoratedBox(
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: palette.border)),
              ),
              child: NavigationBar(
                selectedIndex: navigationShell.currentIndex,
                onDestinationSelected: _goBranch,
                destinations: [
                  for (final d in destinations)
                    NavigationDestination(icon: Icon(d.icon), selectedIcon: Icon(d.selected), label: d.label),
                ],
              ),
            ),
          );
        }
        final extended = constraints.maxWidth >= Breakpoints.large;
        return Scaffold(
          body: Row(
            children: [
              SafeArea(
                right: false,
                child: NavigationRail(
                  selectedIndex: navigationShell.currentIndex,
                  onDestinationSelected: _goBranch,
                  extended: extended,
                  minExtendedWidth: 220,
                  labelType: extended ? NavigationRailLabelType.none : NavigationRailLabelType.all,
                  leading: Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.sm, bottom: AppSpacing.xxl),
                    child: _Brand(extended: extended, title: l10n.appTitle),
                  ),
                  destinations: [
                    for (final d in destinations)
                      NavigationRailDestination(
                        icon: Icon(d.icon),
                        selectedIcon: Icon(d.selected),
                        label: Text(d.label),
                      ),
                  ],
                ),
              ),
              const VerticalDivider(width: 1),
              Expanded(child: navigationShell),
            ],
          ),
        );
      },
    );
  }
}

/// Monogram + wordmark at the top of the rail.
class _Brand extends StatelessWidget {
  const _Brand({required this.extended, required this.title});

  final bool extended;
  final String title;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final mark = ExcludeSemantics(
      child: Container(
        width: AppSizes.avatar,
        height: AppSizes.avatar,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(AppRadii.md)),
        child: Text('TD', style: context.textStyles.titleSmall?.copyWith(color: colors.onPrimary, letterSpacing: -0.3)),
      ),
    );
    return Semantics(
      header: true,
      label: title,
      child: extended
          ? SizedBox(
              width: 220 - AppSpacing.xxl,
              child: Row(
                children: [
                  mark,
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: ExcludeSemantics(
                      child: Text(title, style: context.textStyles.titleMedium, overflow: TextOverflow.ellipsis),
                    ),
                  ),
                ],
              ),
            )
          : mark,
    );
  }
}
