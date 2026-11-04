import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:top_dub/core/ui/app_shell.dart';
import 'package:top_dub/core/ui/status_views.dart';
import 'package:top_dub/features/home/presentation/view/home_page.dart';
import 'package:top_dub/features/jobs/presentation/view/job_detail_page.dart';
import 'package:top_dub/features/jobs/presentation/view/jobs_page.dart';
import 'package:top_dub/features/news/presentation/view/news_page.dart';
import 'package:top_dub/features/places/presentation/view/places_page.dart';
import 'package:top_dub/features/rentals/presentation/view/rental_detail_page.dart';
import 'package:top_dub/features/rentals/presentation/view/rentals_page.dart';
import 'package:top_dub/l10n/app_localizations.dart';

GoRouter createRouter() => GoRouter(
  initialLocation: HomePage.routePath,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [GoRoute(name: HomePage.routeName, path: HomePage.routePath, builder: (_, _) => const HomePage())],
        ),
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
            GoRoute(
              name: JobsPage.routeName,
              path: JobsPage.routePath,
              // `?q=` (from the home search) runs that search; `at` tells repeats apart.
              builder: (_, state) =>
                  JobsPage(initialQuery: state.uri.queryParameters['q'], requestId: state.uri.queryParameters['at']),
              routes: [
                GoRoute(
                  name: JobDetailPage.routeName,
                  path: JobDetailPage.routePath,
                  builder: (_, state) {
                    final id = state.pathParameters['id']!;
                    return JobDetailPage(key: ValueKey(id), jobId: id);
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [GoRoute(name: NewsPage.routeName, path: NewsPage.routePath, builder: (_, _) => const NewsPage())],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(name: PlacesPage.routeName, path: PlacesPage.routePath, builder: (_, _) => const PlacesPage()),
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
