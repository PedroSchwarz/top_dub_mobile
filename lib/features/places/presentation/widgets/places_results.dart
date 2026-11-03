import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/core/ui/responsive_card_list.dart';
import 'package:top_dub/core/ui/status_views.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/presentation/widgets/place_card.dart';
import 'package:top_dub/l10n/app_localizations.dart';

class PlacesResults extends StatelessWidget {
  const PlacesResults({
    required this.status,
    required this.result,
    required this.failure,
    required this.failureDetail,
    required this.onRetry,
    required this.onOpenUrl,
    super.key,
  });

  final SearchStatus status;
  final PlacesResult? result;
  final AppFailure? failure;
  final String? failureDetail;
  final VoidCallback onRetry;
  final ValueChanged<String> onOpenUrl;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final result = this.result;

    if (result == null) {
      return switch (status) {
        SearchStatus.failure => ErrorView(
          message: (failure ?? AppFailure.unknown).message(l10n),
          detail: failureDetail,
          retryLabel: l10n.retry,
          onRetry: onRetry,
        ),
        _ => LoadingView(message: l10n.placesLoading),
      };
    }

    final loading = status == SearchStatus.loading;
    return Column(
      children: [
        SizedBox(height: 4, child: loading ? LinearProgressIndicator(semanticsLabel: l10n.placesLoading) : null),
        Expanded(
          child: ResponsiveCardList(
            maxItemWidth: 400,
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
    final text = context.textStyles;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text(l10n.placesSummary(result.total), style: text.titleMedium)),
        const SizedBox(height: AppSpacing.xs),
        Text(l10n.placesAttribution, style: text.bodySmall?.copyWith(color: context.palette.textMuted)),
        if (result.results.isEmpty) ...[
          const SizedBox(height: AppSpacing.xxl),
          Text(l10n.placesEmpty, style: text.bodyLarge),
        ],
      ],
    );
  }
}
