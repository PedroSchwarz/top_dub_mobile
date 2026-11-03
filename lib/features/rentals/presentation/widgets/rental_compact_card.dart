import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/features/rentals/data/rental_models.dart';
import 'package:top_dub/features/rentals/presentation/widgets/listing_facts.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_card.dart';
import 'package:top_dub/features/rentals/presentation/widgets/score_badge.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// A small rental card for carousels: photo, rank, score, price and address.
/// One button for screen readers, like [RentalCard].
class RentalCompactCard extends StatelessWidget {
  const RentalCompactCard({required this.ranked, required this.onTap, super.key});

  final RankedListing ranked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final text = context.textStyles;
    final listing = ranked.listing;
    final price = listingPrice(listing, l10n);
    final percent = scorePercent(ranked.score);
    final facts = listingFacts(ranked, l10n).take(2).map((f) => f.text).join(' · ');

    return Semantics(
      button: true,
      label: [l10n.rankSemantics(ranked.rank), l10n.scoreSemantics(percent), price, listing.address].join(', '),
      hint: l10n.openDetails,
      onTap: onTap,
      excludeSemantics: true,
      child: Card(
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 4 / 3,
                    child: listing.photo == null
                        ? ColoredBox(
                            color: palette.surfaceSunken,
                            child: Center(
                              child: Icon(Icons.apartment_rounded, size: AppSizes.iconXl, color: palette.textMuted),
                            ),
                          )
                        : ListingPhoto(url: listing.photo!),
                  ),
                  PositionedDirectional(
                    top: AppSpacing.sm,
                    start: AppSpacing.sm,
                    child: RankBadge(rank: ranked.rank),
                  ),
                  PositionedDirectional(
                    top: AppSpacing.sm,
                    end: AppSpacing.sm,
                    child: AppPill(label: '$percent', icon: Icons.insights_rounded, tone: scoreTone(ranked.score)),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(price, style: text.titleMedium.tabular, maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      listing.address,
                      style: text.bodySmall?.copyWith(color: palette.textMuted),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (facts.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        facts,
                        style: text.labelSmall?.copyWith(color: palette.textMuted),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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
