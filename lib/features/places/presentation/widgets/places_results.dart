import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/core/ui/loading_card_list.dart';
import 'package:top_dub/core/ui/responsive_card_list.dart';
import 'package:top_dub/core/ui/status_views.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/presentation/widgets/place_card.dart';
import 'package:top_dub/features/places/presentation/widgets/place_card_skeleton.dart';
import 'package:top_dub/l10n/app_localizations.dart';

class PlacesResults extends StatelessWidget {
  const PlacesResults({
    required this.status,
    required this.result,
    required this.failure,
    required this.failureDetail,
    required this.onRetry,
    required this.onOpenUrl,
    this.onShowAll,
    this.onRefresh,
    super.key,
  });

  final SearchStatus status;
  final PlacesResult? result;
  final AppFailure? failure;
  final String? failureDetail;
  final VoidCallback onRetry;
  final ValueChanged<String> onOpenUrl;

  /// Clears the category filter; null when no category is selected.
  final VoidCallback? onShowAll;

  /// Pull to refresh; completes when the reload finishes.
  final RefreshCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final result = this.result;

    if (result == null) {
      return switch (status) {
        SearchStatus.failure => Refreshable(
          onRefresh: onRefresh,
          child: ErrorView(
            message: (failure ?? AppFailure.unknown).message(l10n),
            detail: failureDetail,
            retryLabel: l10n.retry,
            onRetry: onRetry,
          ),
        ),
        _ => LoadingCardList(message: l10n.placesLoading, maxItemWidth: 420, skeleton: const PlaceCardSkeleton()),
      };
    }

    final loading = status == SearchStatus.loading;
    if (result.results.isEmpty && !loading) {
      return Refreshable(
        onRefresh: onRefresh,
        child: EmptyView(
          icon: Icons.travel_explore_rounded,
          message: l10n.placesEmpty,
          actionLabel: onShowAll == null ? null : l10n.placesShowAll,
          onAction: onShowAll,
        ),
      );
    }

    return Column(
      children: [
        // Reserve the bar's height so results don't jump when it appears.
        SizedBox(
          height: 2,
          child: loading ? LinearProgressIndicator(minHeight: 2, semanticsLabel: l10n.placesLoading) : null,
        ),
        Expanded(
          child: Refreshable(
            onRefresh: onRefresh,
            child: ResponsiveCardList(
              maxItemWidth: 420,
              header: _PlacesHeader(result: result),
              itemCount: result.results.length,
              itemBuilder: (context, i) {
                final place = result.results[i];
                final maps = place.mapsUrl;
                return PlaceCard(
                  place: place,
                  onReadMore: () => onOpenUrl(place.wikipediaUrl),
                  onOpenMap: maps == null ? null : () => onOpenUrl(maps),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _PlacesHeader extends StatelessWidget {
  const _PlacesHeader({required this.result});

  final PlacesResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final text = context.textStyles;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(header: true, child: Text(l10n.placesSummary(result.total), style: text.titleMedium)),
        const SizedBox(height: AppSpacing.md),
        // Same collapsible "About this ranking" note as the rentals list.
        DecoratedBox(
          decoration: BoxDecoration(
            color: palette.surfaceRaised,
            borderRadius: BorderRadius.circular(AppRadii.md),
            border: Border.all(color: palette.border),
          ),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            childrenPadding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.md),
            leading: Icon(Icons.info_outline_rounded, color: palette.info.solid, size: AppSizes.iconMd),
            title: Text(l10n.notesTitle, style: text.labelLarge),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.placesAttribution, style: text.bodySmall?.copyWith(color: palette.textMuted)),
              for (final note in result.notes) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(note, style: text.bodySmall?.copyWith(color: palette.textMuted)),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
