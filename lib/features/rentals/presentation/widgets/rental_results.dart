import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/core/ui/loading_card_list.dart';
import 'package:top_dub/core/ui/responsive_card_list.dart';
import 'package:top_dub/core/ui/status_views.dart';
import 'package:top_dub/features/rentals/data/rental_models.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_card.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_card_skeleton.dart';
import 'package:top_dub/l10n/app_localizations.dart';

class RentalResults extends StatelessWidget {
  const RentalResults({
    required this.status,
    required this.result,
    required this.failure,
    required this.failureDetail,
    required this.onRetry,
    required this.onOpen,
    this.onEditFilters,
    this.onRefresh,
    super.key,
  });

  final SearchStatus status;
  final RentalSearchResult? result;
  final AppFailure? failure;
  final String? failureDetail;
  final VoidCallback onRetry;
  final ValueChanged<RankedListing> onOpen;

  /// Null when the filters are already on screen (wide layouts).
  final VoidCallback? onEditFilters;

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
        _ => LoadingCardList(
          message: l10n.rentalsLoading,
          hint: l10n.rentalsLoadingHint,
          skeleton: const RentalCardSkeleton(),
        ),
      };
    }

    final loading = status == SearchStatus.loading;
    if (result.results.isEmpty && !loading) {
      return Refreshable(
        onRefresh: onRefresh,
        child: EmptyView(
          icon: Icons.search_off,
          message: l10n.rentalsEmpty,
          actionLabel: onEditFilters == null ? null : l10n.editFilters,
          onAction: onEditFilters,
        ),
      );
    }

    return Column(
      children: [
        // Reserve the bar's height so results don't jump when it appears.
        SizedBox(
          height: 2,
          child: loading ? LinearProgressIndicator(minHeight: 2, semanticsLabel: l10n.rentalsUpdating) : null,
        ),
        Expanded(
          child: Refreshable(
            onRefresh: onRefresh,
            child: ResponsiveCardList(
              header: _ResultsHeader(result: result),
              itemCount: result.results.length,
              itemBuilder: (context, i) {
                final ranked = result.results[i];
                return RentalCard(ranked: ranked, onTap: () => onOpen(ranked));
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _ResultsHeader extends StatelessWidget {
  const _ResultsHeader({required this.result});

  final RentalSearchResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final info = palette.tone(Tone.info);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(l10n.rentalsSummary(result.returned, result.totalScraped), style: context.textStyles.titleMedium),
        ),
        if (result.notes.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          DecoratedBox(
            decoration: BoxDecoration(
              color: palette.surfaceRaised,
              borderRadius: BorderRadius.circular(AppRadii.md),
              border: Border.all(color: palette.border),
            ),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              childrenPadding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.md),
              leading: Icon(Icons.info_outline_rounded, color: info.solid, size: AppSizes.iconMd),
              title: Text(l10n.notesTitle, style: context.textStyles.labelLarge),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final note in result.notes)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ExcludeSemantics(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 7, right: AppSpacing.sm),
                            child: Container(
                              width: 4,
                              height: 4,
                              decoration: BoxDecoration(color: palette.textMuted, shape: BoxShape.circle),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(note, style: context.textStyles.bodySmall?.copyWith(color: palette.textMuted)),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
