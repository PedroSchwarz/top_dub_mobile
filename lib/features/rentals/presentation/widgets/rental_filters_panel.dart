import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/form_layout.dart';
import 'package:top_dub/features/rentals/data/rental_filters.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_labels.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// The rental search form. Holds a local draft and hands the finished
/// [RentalFilters] to [onSubmitted]; it never talks to a bloc.
class RentalFiltersPanel extends StatefulWidget {
  const RentalFiltersPanel({required this.initialFilters, required this.onSubmitted, this.scrollController, super.key});

  final RentalFilters initialFilters;
  final ValueChanged<RentalFilters> onSubmitted;

  /// Supplied when the panel lives in a draggable bottom sheet.
  final ScrollController? scrollController;

  @override
  State<RentalFiltersPanel> createState() => _RentalFiltersPanelState();
}

class _RentalFiltersPanelState extends State<RentalFiltersPanel> {
  final _formKey = GlobalKey<FormState>();
  late final _target = TextEditingController();
  late final _minPrice = TextEditingController();
  late final _maxPrice = TextEditingController();
  late final _minBeds = TextEditingController();
  late final _maxBeds = TextEditingController();
  late PropertyType? _propertyType;
  late Set<Perk> _mustHave;
  late RankingWeights _weights;
  late int _pages;
  late bool _details;
  late bool _transit;

  @override
  void initState() {
    super.initState();
    _load(widget.initialFilters);
  }

  void _load(RentalFilters f) {
    _target.text = f.target ?? '';
    _minPrice.text = f.minPrice?.toString() ?? '';
    _maxPrice.text = f.maxPrice?.toString() ?? '';
    _minBeds.text = f.minBeds?.toString() ?? '';
    _maxBeds.text = f.maxBeds?.toString() ?? '';
    _propertyType = f.propertyType;
    _mustHave = {...f.mustHave};
    _weights = f.weights;
    _pages = f.pages;
    _details = f.details;
    _transit = f.transit;
  }

  @override
  void dispose() {
    for (final c in [_target, _minPrice, _maxPrice, _minBeds, _maxBeds]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _validateInt(String? raw, AppLocalizations l10n) =>
      parseOptionalInt(raw ?? '').$2 ? null : l10n.invalidNumber;

  String? _validateMin(String? raw, TextEditingController max, AppLocalizations l10n) {
    final (minValue, ok) = parseOptionalInt(raw ?? '');
    if (!ok) return l10n.invalidNumber;
    final (maxValue, maxOk) = parseOptionalInt(max.text);
    if (minValue != null && maxOk && maxValue != null && minValue > maxValue) return l10n.minAboveMax;
    return null;
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final target = _target.text.trim();
    widget.onSubmitted(
      widget.initialFilters.copyWith(
        target: target.isEmpty ? null : target,
        minPrice: parseOptionalInt(_minPrice.text).$1,
        maxPrice: parseOptionalInt(_maxPrice.text).$1,
        minBeds: parseOptionalInt(_minBeds.text).$1,
        maxBeds: parseOptionalInt(_maxBeds.text).$1,
        propertyType: _propertyType,
        mustHave: _mustHave,
        weights: _weights,
        pages: _pages,
        details: _details,
        transit: _transit,
      ),
    );
  }

  void _reset() => setState(() {
    _load(const RentalFilters());
    _formKey.currentState?.reset();
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    TextFormField numberField(TextEditingController c, String label, FormFieldValidator<String> validator) =>
        TextFormField(
          controller: c,
          decoration: InputDecoration(labelText: label),
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: validator,
        );

    String pct(double v) => l10n.percent((v * 100).round());

    Widget weight(String label, double value, RankingWeights Function(double) update) => LabeledSlider(
      label: label,
      valueText: pct(value),
      value: value,
      divisions: 20,
      onChanged: (v) => setState(() => _weights = update(v)),
    );

    return Form(
      key: _formKey,
      child: FiltersLayout(
        title: l10n.filtersTitle,
        scrollController: widget.scrollController,
        actions: [
          TextButton(onPressed: _reset, child: Text(l10n.resetFilters)),
          FilledButton.icon(onPressed: _submit, icon: const Icon(Icons.search_rounded), label: Text(l10n.search)),
        ],
        children: [
          TextFormField(
            controller: _target,
            decoration: InputDecoration(
              labelText: l10n.commuteTarget,
              helperText: l10n.commuteTargetHelper,
              helperMaxLines: 3,
              prefixIcon: const Icon(Icons.place_outlined),
            ),
            keyboardType: TextInputType.streetAddress,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: AppSpacing.lg),
          ResponsiveFieldPair(
            first: numberField(_minPrice, l10n.minRent, (v) => _validateMin(v, _maxPrice, l10n)),
            second: numberField(_maxPrice, l10n.maxRent, (v) => _validateInt(v, l10n)),
          ),
          const SizedBox(height: AppSpacing.md),
          ResponsiveFieldPair(
            first: numberField(_minBeds, l10n.minBeds, (v) => _validateMin(v, _maxBeds, l10n)),
            second: numberField(_maxBeds, l10n.maxBeds, (v) => _validateInt(v, l10n)),
          ),
          SectionHeader(l10n.propertyType),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.none, // chips already pad to a 48dp tap target
            children: [
              for (final type in <PropertyType?>[null, ...PropertyType.values])
                ChoiceChip(
                  label: Text(type.label(l10n)),
                  selected: _propertyType == type,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _propertyType = type),
                ),
            ],
          ),
          SectionHeader(l10n.mustHaveTitle),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.none, // chips already pad to a 48dp tap target
            children: [
              for (final perk in Perk.values)
                FilterChip(
                  label: Text(perk.label(l10n)),
                  selected: _mustHave.contains(perk),
                  onSelected: (on) => setState(() => on ? _mustHave.add(perk) : _mustHave.remove(perk)),
                ),
            ],
          ),
          SectionHeader(l10n.weightsTitle, description: l10n.weightsHelp),
          weight(l10n.componentValue, _weights.value, (v) => _weights.copyWith(value: v)),
          weight(l10n.componentLocation, _weights.location, (v) => _weights.copyWith(location: v)),
          weight(l10n.componentReviews, _weights.reviews, (v) => _weights.copyWith(reviews: v)),
          weight(l10n.componentPerks, _weights.perks, (v) => _weights.copyWith(perks: v)),
          SectionHeader(l10n.advancedTitle),
          LabeledSlider(
            label: l10n.pagesToScrape(_pages),
            valueText: '$_pages',
            helper: l10n.pagesHelp,
            value: _pages.toDouble(),
            min: 1,
            max: 10,
            divisions: 9,
            onChanged: (v) => setState(() => _pages = v.round()),
          ),
          const SizedBox(height: AppSpacing.sm),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.readFullListings),
            subtitle: Text(l10n.readFullListingsHelp),
            value: _details,
            onChanged: (v) => setState(() => _details = v),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.scoreTransit),
            subtitle: Text(l10n.scoreTransitHelp),
            value: _transit,
            onChanged: (v) => setState(() => _transit = v),
          ),
        ],
      ),
    );
  }
}
