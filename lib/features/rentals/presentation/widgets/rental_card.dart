import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/network_photo.dart';
import 'package:top_dub/features/rentals/data/rental_models.dart';
import 'package:top_dub/features/rentals/presentation/widgets/listing_facts.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_labels.dart';
import 'package:top_dub/features/rentals/presentation/widgets/score_badge.dart';
import 'package:top_dub/features/rentals/presentation/widgets/score_breakdown_view.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// One ranked listing. The whole card is a single button for screen readers,
/// with a summary label, since it has only one action (open details).
class RentalCard extends StatelessWidget {
  const RentalCard({required this.ranked, required this.onTap, this.maxPerks = 4, super.key});

  final RankedListing ranked;
  final VoidCallback onTap;
  final int maxPerks;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final text = context.textStyles;
    final listing = ranked.listing;
    final price = listingPrice(listing, l10n);
    final facts = listingFacts(ranked, l10n);
    final perks = ranked.perksFound;
    final hasPhoto = listing.photo != null;

    final summary = [
      l10n.rankSemantics(ranked.rank),
      l10n.scoreSemantics(scorePercent(ranked.score)),
      price,
      listing.address,
      ...facts.map((f) => f.text),
    ].join(', ');

    return Semantics(
      button: true,
      label: summary,
      hint: l10n.openDetails,
      // excludeSemantics drops the InkWell's tap action, so it is declared here.
      onTap: onTap,
      excludeSemantics: true,
      child: Card(
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (hasPhoto)
                Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: 16 / 10,
                      child: ListingPhoto(url: listing.photo!),
                    ),
                    PositionedDirectional(
                      top: AppSpacing.md,
                      start: AppSpacing.md,
                      child: RankBadge(rank: ranked.rank),
                    ),
                  ],
                ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!hasPhoto) ...[RankBadge(rank: ranked.rank), const SizedBox(height: AppSpacing.md)],
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(price, style: text.titleLarge.tabular),
                              const SizedBox(height: AppSpacing.xxs),
                              Text(
                                listing.address,
                                style: text.bodyMedium?.copyWith(color: palette.textMuted),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        ScoreBadge(score: ranked.score),
                      ],
                    ),
                    if (facts.isNotEmpty) ...[const SizedBox(height: AppSpacing.md), ListingFactsWrap(facts: facts)],
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
                      child: Divider(),
                    ),
                    ScoreBreakdownView(breakdown: ranked.breakdown, dense: true),
                    if (perks.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.lg),
                      Wrap(
                        spacing: AppSpacing.xs + 2,
                        runSpacing: AppSpacing.xs + 2,
                        children: [
                          for (final p in perks.take(maxPerks))
                            AppPill(label: perkLabelFromWire(p, l10n), outlined: true),
                          if (perks.length > maxPerks) AppPill(label: l10n.morePerks(perks.length - maxPerks)),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A listing photo with an apartment placeholder. See [NetworkPhoto].
class ListingPhoto extends StatelessWidget {
  const ListingPhoto({required this.url, this.semanticLabel, super.key});

  final String url;

  /// Null for decorative photos (e.g. inside a card that already has a label).
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) =>
      NetworkPhoto(url: url, placeholderIcon: Icons.apartment_rounded, semanticLabel: semanticLabel);
}
