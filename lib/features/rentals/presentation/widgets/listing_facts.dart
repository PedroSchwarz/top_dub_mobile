import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/features/rentals/data/rental_models.dart';
import 'package:top_dub/l10n/app_localizations.dart';

typedef ListingFact = ({IconData icon, String text});

/// Short facts shown under a listing (beds, baths, BER, distance, transit).
List<ListingFact> listingFacts(RankedListing r, AppLocalizations l10n) => [
  if (r.listing.beds != null) (icon: Icons.bed_outlined, text: l10n.beds(r.listing.beds!)),
  if (r.listing.baths != null) (icon: Icons.bathtub_outlined, text: l10n.baths(r.listing.baths!)),
  if (r.listing.ber != null && r.listing.ber!.isNotEmpty)
    (icon: Icons.bolt_outlined, text: l10n.berRating(r.listing.ber!)),
  if (r.distanceKm != null) (icon: Icons.near_me_outlined, text: l10n.distanceAway(l10n.kilometres(r.distanceKm!))),
  if (r.transitStopsNearby != null)
    (icon: Icons.directions_transit_outlined, text: l10n.transitStops(r.transitStopsNearby!)),
];

String listingPrice(Listing listing, AppLocalizations l10n) =>
    listing.priceMonthly == null ? l10n.priceOnRequest : l10n.pricePerMonth(l10n.euros(listing.priceMonthly!));

class ListingFactsWrap extends StatelessWidget {
  const ListingFactsWrap({required this.facts, super.key});

  final List<ListingFact> facts;

  @override
  Widget build(BuildContext context) {
    final color = context.palette.textMuted;
    return Wrap(
      spacing: AppSpacing.lg,
      runSpacing: AppSpacing.xs + 2,
      children: [
        for (final f in facts)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(f.icon, size: AppSizes.iconSm, color: color),
              const SizedBox(width: AppSpacing.xs + 2),
              Flexible(
                child: Text(f.text, style: context.textStyles.bodySmall?.copyWith(color: color)),
              ),
            ],
          ),
      ],
    );
  }
}
