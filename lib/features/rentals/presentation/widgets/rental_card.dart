import 'package:flutter/material.dart';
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
    final theme = Theme.of(context);
    final listing = ranked.listing;
    final price = listingPrice(listing, l10n);
    final facts = listingFacts(ranked, l10n);
    final perks = ranked.perksFound;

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
              if (listing.photo != null)
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.network(
                    listing.photo!,
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                    errorBuilder: (_, _, _) => ColoredBox(
                      color: theme.colorScheme.surfaceContainerHighest,
                      child: Icon(Icons.apartment, size: 48, color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RankBadge(rank: ranked.rank),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(price, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                              const SizedBox(height: 2),
                              Text(
                                listing.address,
                                style: theme.textTheme.bodyMedium,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        ScoreBadge(score: ranked.score),
                      ],
                    ),
                    if (facts.isNotEmpty) ...[const SizedBox(height: 8), ListingFactsWrap(facts: facts)],
                    const SizedBox(height: 12),
                    ScoreBreakdownView(breakdown: ranked.breakdown, dense: true),
                    if (perks.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final p in perks.take(maxPerks)) _PerkPill(text: perkLabelFromWire(p, l10n)),
                          if (perks.length > maxPerks) _PerkPill(text: l10n.morePerks(perks.length - maxPerks)),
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

/// Non-interactive label (a Chip would suggest it can be tapped).
class _PerkPill extends StatelessWidget {
  const _PerkPill({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(color: scheme.secondaryContainer, borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Text(
          text,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(color: scheme.onSecondaryContainer),
        ),
      ),
    );
  }
}
