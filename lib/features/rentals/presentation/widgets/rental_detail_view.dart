import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/breakpoints.dart';
import 'package:top_dub/core/ui/form_layout.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/core/ui/markdown_text.dart';
import 'package:top_dub/features/rentals/data/rental_models.dart';
import 'package:top_dub/features/rentals/presentation/widgets/listing_facts.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_card.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_labels.dart';
import 'package:top_dub/features/rentals/presentation/widgets/score_badge.dart';
import 'package:top_dub/features/rentals/presentation/widgets/score_breakdown_view.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// Full listing with its score explained. Two columns on wide windows, with
/// the score card alongside the content.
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
        final gutter = wide ? AppSpacing.xxxl : AppSpacing.lg;
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(gutter, AppSpacing.xl, gutter, AppSpacing.huge),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: wide ? 1160 : Breakpoints.maxContentWidth),
              child: wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: main),
                        const SizedBox(width: AppSpacing.xxxl),
                        Expanded(flex: 2, child: score),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        main,
                        const SizedBox(height: AppSpacing.xxl),
                        score,
                      ],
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
    final palette = context.palette;
    final text = context.textStyles;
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
        if (listing.photo != null) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.xl),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: ListingPhoto(url: listing.photo!, semanticLabel: l10n.listingPhoto(listing.address)),
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
        ],
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: RankBadge(rank: ranked.rank),
        ),
        const SizedBox(height: AppSpacing.md),
        Semantics(header: true, child: Text(listingPrice(listing, l10n), style: text.headlineMedium.tabular)),
        const SizedBox(height: AppSpacing.xs),
        SelectableText(listing.address, style: text.bodyLarge?.copyWith(color: palette.textMuted)),
        const SizedBox(height: AppSpacing.lg),
        ListingFactsWrap(facts: listingFacts(ranked, l10n)),
        const SizedBox(height: AppSpacing.xxl),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: FilledButton.icon(
            onPressed: onOpenListing,
            icon: const Icon(Icons.open_in_new_rounded, size: AppSizes.iconMd),
            label: Text(l10n.openListing),
          ),
        ),
        if (extraFacts.isNotEmpty) ...[
          SectionHeader(l10n.detailsTitle, style: text.titleMedium),
          _FactList(facts: extraFacts),
        ],
        if (listing.description.isNotEmpty) ...[
          SectionHeader(l10n.descriptionTitle, style: text.titleMedium),
          MarkdownText(listing.description),
        ],
        if (listing.features.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          for (final feature in listing.features)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ExcludeSemantics(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 2, right: AppSpacing.sm),
                      child: Icon(Icons.check_rounded, size: AppSizes.iconSm, color: palette.success.solid),
                    ),
                  ),
                  Expanded(child: Text(feature, style: text.bodyMedium)),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

/// Facts in a bordered list with hairline separators.
class _FactList extends StatelessWidget {
  const _FactList({required this.facts});

  final List<String> facts;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: palette.surfaceRaised,
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, fact) in facts.indexed) ...[
            if (i > 0) const Divider(indent: AppSpacing.lg, endIndent: AppSpacing.lg),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
              child: Text(fact, style: context.textStyles.bodyMedium),
            ),
          ],
        ],
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  const _ScoreCard({required this.ranked});

  final RankedListing ranked;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.textStyles;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Semantics(header: true, child: Text(l10n.scoreBreakdownTitle, style: text.titleMedium)),
                ),
                const SizedBox(width: AppSpacing.md),
                ScoreBadge(score: ranked.score, large: true),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
              child: Divider(),
            ),
            ScoreBreakdownView(breakdown: ranked.breakdown),
            SectionHeader(l10n.perksFoundTitle),
            if (ranked.perksFound.isEmpty)
              Text(l10n.noPerksFound, style: text.bodyMedium?.copyWith(color: context.palette.textMuted))
            else
              Wrap(
                spacing: AppSpacing.xs + 2,
                runSpacing: AppSpacing.xs + 2,
                children: [
                  for (final p in ranked.perksFound)
                    AppPill(label: perkLabelFromWire(p, l10n), icon: Icons.check_rounded, tone: Tone.success),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
