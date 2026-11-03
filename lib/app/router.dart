import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:top_dub/core/ui/app_shell.dart';
import 'package:top_dub/core/ui/status_views.dart';
import 'package:top_dub/features/jobs/presentation/view/jobs_page.dart';
import 'package:top_dub/features/rentals/presentation/view/rental_detail_page.dart';
import 'package:top_dub/features/rentals/presentation/view/rentals_page.dart';
import 'package:top_dub/l10n/app_localizations.dart';

GoRouter createRouter() => GoRouter(
  initialLocation: RentalsPage.routePath,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: RentalsPage.routeName,
              path: RentalsPage.routePath,
              builder: (_, _) => const RentalsPage(),
              routes: [
                GoRoute(
                  name: RentalDetailPage.routeName,
                  path: RentalDetailPage.routePath,
                  builder: (_, state) {
                    final id = state.pathParameters['id']!;
                    return RentalDetailPage(key: ValueKey(id), listingId: id);
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(name: JobsPage.routeName, path: JobsPage.routePath, builder: (_, _) => const JobsPage()),
          ],
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(),
    body: EmptyView(
      icon: Icons.explore_off_outlined,
      message: AppLocalizations.of(context).pageNotFound,
      actionLabel: AppLocalizations.of(context).goToRentals,
      onAction: () => context.goNamed(RentalsPage.routeName),
    ),
  ),
);
