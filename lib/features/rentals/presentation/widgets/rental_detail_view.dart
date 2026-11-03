import 'package:flutter/material.dart';
import 'package:top_dub/core/ui/breakpoints.dart';
import 'package:top_dub/core/ui/form_layout.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/features/rentals/data/rental_models.dart';
import 'package:top_dub/features/rentals/presentation/widgets/listing_facts.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_labels.dart';
import 'package:top_dub/features/rentals/presentation/widgets/score_badge.dart';
import 'package:top_dub/features/rentals/presentation/widgets/score_breakdown_view.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// Full listing with its score explained. Two columns on wide windows.
class RentalDetailView extends StatelessWidget {
  const RentalDetailView({required this.ranked, required this.onOpenListing, super.key});

  final RankedListing ranked;
  final VoidCallback onOpenListing;

  @override
  Widget build(BuildContext context) {
    final main = _MainColumn(ranked: ranked, onOpenListing: onOpenListing);
    final score = _ScoreCard(ranked: ranked);

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= Breakpoints.expanded;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: wide ? 1200 : Breakpoints.maxContentWidth),
              child: wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: main),
                        const SizedBox(width: 24),
                        Expanded(flex: 2, child: score),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [main, const SizedBox(height: 16), score],
                    ),
            ),
          ),
        );
      },
    );
  }
}

class _MainColumn extends StatelessWidget {
  const _MainColumn({required this.ranked, required this.onOpenListing});

  final RankedListing ranked;
  final VoidCallback onOpenListing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final listing = ranked.listing;

    final extraFacts = <String>[
      if (listing.deposit != null) l10n.deposit(l10n.euros(listing.deposit!)),
      if (listing.availableFrom != null) l10n.availableFrom(l10n.date(listing.availableFrom!)),
      if (listing.listedAt != null) l10n.listedOn(l10n.date(listing.listedAt!)),
      if (listing.eircode != null) l10n.eircode(listing.eircode!),
      if (ranked.areaMedianPrice != null) l10n.areaMedian(l10n.euros(ranked.areaMedianPrice!)),
      if (listing.isPrivateLandlord)
        l10n.privateLandlord
      else if (listing.agent != null)
        ranked.agentRating == null
            ? l10n.agentNoRating(listing.agent!)
            : l10n.agentRating(listing.agent!, ranked.agentRating!.toStringAsFixed(1), ranked.agentRatingCount ?? 0),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (listing.photo != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                listing.photo!,
                fit: BoxFit.cover,
                semanticLabel: l10n.listingPhoto(listing.address),
                errorBuilder: (_, _, _) => ColoredBox(color: theme.colorScheme.surfaceContainerHighest),
              ),
            ),
          ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RankBadge(rank: ranked.rank),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(listingPrice(listing, l10n), style: theme.textTheme.headlineSmall),
                  ),
                  const SizedBox(height: 4),
                  SelectableText(listing.address, style: theme.textTheme.titleMedium),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ListingFactsWrap(facts: listingFacts(ranked, l10n)),
        const SizedBox(height: 16),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: FilledButton.icon(
            onPressed: onOpenListing,
            icon: const Icon(Icons.open_in_new),
            label: Text(l10n.openListing),
          ),
        ),
        if (extraFacts.isNotEmpty) ...[
          SectionHeader(l10n.detailsTitle, style: theme.textTheme.titleMedium),
          for (final fact in extraFacts)
            Padding(padding: const EdgeInsets.only(bottom: 4), child: Text(fact, style: theme.textTheme.bodyMedium)),
        ],
        if (listing.description.isNotEmpty) ...[
          SectionHeader(l10n.descriptionTitle, style: theme.textTheme.titleMedium),
          SelectableText(listing.description, style: theme.textTheme.bodyMedium),
        ],
        if (listing.features.isNotEmpty) ...[
          const SizedBox(height: 12),
          for (final feature in listing.features)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ExcludeSemantics(child: Text('•  ')),
                  Expanded(child: Text(feature, style: theme.textTheme.bodyMedium)),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

class _ScoreCard extends StatelessWidget {
  const _ScoreCard({required this.ranked});

  final RankedListing ranked;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(l10n.scoreBreakdownTitle, style: theme.textTheme.titleMedium),
                  ),
                ),
                ScoreBadge(score: ranked.score, large: true),
              ],
            ),
            const SizedBox(height: 16),
            ScoreBreakdownView(breakdown: ranked.breakdown),
            SectionHeader(l10n.perksFoundTitle),
            if (ranked.perksFound.isEmpty)
              Text(l10n.noPerksFound, style: theme.textTheme.bodyMedium)
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final p in ranked.perksFound)
                    Chip(avatar: const Icon(Icons.check, size: 18), label: Text(perkLabelFromWire(p, l10n))),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
