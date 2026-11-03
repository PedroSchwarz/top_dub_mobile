import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:top_dub/app/di/locator.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/breakpoints.dart';
import 'package:top_dub/core/ui/open_url.dart';
import 'package:top_dub/features/home/presentation/bloc/home_cubit.dart';
import 'package:top_dub/features/home/presentation/widgets/home_sections.dart';
import 'package:top_dub/features/home/presentation/widgets/job_search_card.dart';
import 'package:top_dub/features/jobs/presentation/view/jobs_page.dart';
import 'package:top_dub/features/news/presentation/view/news_page.dart';
import 'package:top_dub/features/news/presentation/widgets/article_row.dart';
import 'package:top_dub/features/places/presentation/view/places_page.dart';
import 'package:top_dub/features/places/presentation/widgets/place_compact_card.dart';
import 'package:top_dub/features/rentals/presentation/view/rental_detail_page.dart';
import 'package:top_dub/features/rentals/presentation/view/rentals_page.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_compact_card.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// A digest of every feature: top rentals, a quick job search, Dublin
/// headlines and places to visit, each linking to its full tab.
class HomePage extends StatefulWidget {
  const HomePage({this.now, super.key});

  static const routeName = 'home';
  static const routePath = '/home';

  /// Clock for the greeting and "N min ago"; defaults to the current time.
  final DateTime? now;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<HomeCubit>()..load();
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  /// Reloads every section; completes when all have finished.
  Future<void> _refresh() {
    _cubit.load();
    return _cubit.stream.firstWhere((s) => !s.isLoading, orElse: () => _cubit.state);
  }

  String _greeting(AppLocalizations l10n) => switch ((widget.now ?? DateTime.now()).hour) {
    < 12 => l10n.homeGreetingMorning,
    < 18 => l10n.homeGreetingAfternoon,
    _ => l10n.homeGreetingEvening,
  };

  void _searchJobs(String query) => context.goNamed(
    JobsPage.routeName,
    // `at` makes a repeat search for the same words a new request.
    queryParameters: {'q': query, 'at': '${DateTime.now().millisecondsSinceEpoch}'},
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.textStyles;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: const [
          ThemeModeButton(),
          SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        bloc: _cubit,
        builder: (context, state) {
          final rentals = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HomeSectionHeader(
                title: l10n.homeTopRentals,
                icon: Icons.apartment_rounded,
                onSeeAll: () => context.goNamed(RentalsPage.routeName),
              ),
              const SizedBox(height: AppSpacing.sm),
              HomeSectionBody(
                section: state.rentals,
                loadingLabel: l10n.rentalsLoading,
                skeleton: const CompactCardsSkeleton(),
                onRetry: () => _cubit.reload(HomeSection.rentals),
                builder: (context, items) => HomeCarousel(
                  children: [
                    for (final ranked in items)
                      RentalCompactCard(
                        ranked: ranked,
                        onTap: () =>
                            context.goNamed(RentalDetailPage.routeName, pathParameters: {'id': ranked.listing.id}),
                      ),
                  ],
                ),
              ),
            ],
          );

          final news = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HomeSectionHeader(
                title: l10n.homeLatestNews,
                icon: Icons.newspaper_rounded,
                onSeeAll: () => context.goNamed(NewsPage.routeName),
              ),
              const SizedBox(height: AppSpacing.sm),
              HomeSectionBody(
                section: state.news,
                loadingLabel: l10n.newsLoading,
                skeleton: const HeadlinesSkeleton(),
                onRetry: () => _cubit.reload(HomeSection.news),
                builder: (context, items) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: Card(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final (i, article) in items.indexed) ...[
                          if (i > 0) const Divider(),
                          ArticleRow(
                            article: article,
                            now: widget.now,
                            onTap: () => openExternalUrl(context, article.url),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );

          final places = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HomeSectionHeader(
                title: l10n.placesTitle,
                icon: Icons.explore_rounded,
                onSeeAll: () => context.goNamed(PlacesPage.routeName),
              ),
              const SizedBox(height: AppSpacing.sm),
              HomeSectionBody(
                section: state.places,
                loadingLabel: l10n.placesLoading,
                skeleton: const CompactCardsSkeleton(),
                onRetry: () => _cubit.reload(HomeSection.places),
                builder: (context, items) => HomeCarousel(
                  itemWidth: 220,
                  children: [
                    for (final place in items)
                      PlaceCompactCard(place: place, onTap: () => openExternalUrl(context, place.wikipediaUrl)),
                  ],
                ),
              ),
            ],
          );

          final jobs = Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: JobSearchCard(onSearch: _searchJobs),
          );

          return RefreshIndicator(
            onRefresh: _refresh,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= Breakpoints.expanded;
                const gap = SizedBox(height: AppSpacing.xxxl);
                return SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.only(top: AppSpacing.xxl, bottom: AppSpacing.huge),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1200),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Semantics(header: true, child: Text(_greeting(l10n), style: text.headlineMedium)),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  l10n.homeSubtitle,
                                  style: text.bodyLarge?.copyWith(color: context.palette.textMuted),
                                ),
                              ],
                            ),
                          ),
                          gap,
                          rentals,
                          gap,
                          // Side by side when there's room: headlines beside the job search.
                          if (wide)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(flex: 3, child: news),
                                Expanded(
                                  flex: 2,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: AppSizes.tapTarget + AppSpacing.sm),
                                    child: jobs,
                                  ),
                                ),
                              ],
                            )
                          else ...[
                            jobs,
                            gap,
                            news,
                          ],
                          gap,
                          places,
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
