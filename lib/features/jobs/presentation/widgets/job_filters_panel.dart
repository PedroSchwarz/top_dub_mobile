import 'package:flutter/material.dart';
import 'package:top_dub/core/ui/form_layout.dart';
import 'package:top_dub/features/jobs/data/job_filters.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_labels.dart';
import 'package:top_dub/l10n/app_localizations.dart';

class JobFiltersPanel extends StatefulWidget {
  const JobFiltersPanel({
    required this.initialFilters,
    required this.onSubmitted,
    this.scrollController,
    this.autofocus = false,
    super.key,
  });

  final JobFilters initialFilters;
  final ValueChanged<JobFilters> onSubmitted;
  final ScrollController? scrollController;
  final bool autofocus;

  @override
  State<JobFiltersPanel> createState() => _JobFiltersPanelState();
}

class _JobFiltersPanelState extends State<JobFiltersPanel> {
  final _formKey = GlobalKey<FormState>();
  late final _query = TextEditingController();
  late final _location = TextEditingController();
  late final _salary = TextEditingController();
  late final _radius = TextEditingController();
  late final _exclude = TextEditingController();
  late Set<Workplace> _workplace;
  late PostedWithin? _posted;
  late Set<Experience> _experience;
  late Set<JobType> _jobType;
  late int _pages;

  @override
  void initState() {
    super.initState();
    _load(widget.initialFilters);
  }

  void _load(JobFilters f) {
    _query.text = f.query;
    _location.text = f.location;
    _salary.text = f.salaryMin?.toString() ?? '';
    _radius.text = f.radiusKm?.toString() ?? '';
    _exclude.text = f.exclude ?? '';
    _workplace = {...f.workplace};
    _posted = f.postedWithin;
    _experience = {...f.experience};
    _jobType = {...f.jobType};
    _pages = f.pages;
  }

  @override
  void dispose() {
    for (final c in [_query, _location, _salary, _radius, _exclude]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final location = _location.text.trim();
    final exclude = _exclude.text.trim();
    widget.onSubmitted(
      JobFilters(
        query: _query.text.trim(),
        location: location.isEmpty ? 'Dublin' : location,
        workplace: _workplace,
        postedWithin: _posted,
        experience: _experience,
        jobType: _jobType,
        salaryMin: parseOptionalInt(_salary.text).$1,
        radiusKm: parseOptionalInt(_radius.text).$1,
        exclude: exclude.isEmpty ? null : exclude,
        pages: _pages,
      ),
    );
  }

  void _reset() => setState(() {
    _load(JobFilters(query: _query.text));
    _formKey.currentState?.reset();
  });

  Widget _chips<T>({
    required Iterable<T> values,
    required bool Function(T) isSelected,
    required void Function(T, bool) onSelected,
    required String Function(T) label,
  }) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final v in values)
        FilterChip(label: Text(label(v)), selected: isSelected(v), onSelected: (on) => setState(() => onSelected(v, on))),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    String? intValidator(String? v) => parseOptionalInt(v ?? '').$2 ? null : l10n.invalidNumber;

    return Form(
      key: _formKey,
      child: ListView(
        controller: widget.scrollController,
        padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + bottomInset),
        children: [
          Semantics(header: true, child: Text(l10n.filtersTitle, style: theme.textTheme.titleLarge)),
          const SizedBox(height: 16),
          TextFormField(
            controller: _query,
            autofocus: widget.autofocus,
            decoration: InputDecoration(
              labelText: l10n.jobKeywords,
              helperText: l10n.jobKeywordsHelper,
              prefixIcon: const Icon(Icons.search),
            ),
            textInputAction: TextInputAction.search,
            onFieldSubmitted: (_) => _submit(),
            validator: (v) => (v ?? '').trim().isEmpty ? l10n.jobKeywordsRequired : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _location,
            decoration: InputDecoration(labelText: l10n.jobLocation, prefixIcon: const Icon(Icons.place_outlined)),
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.addressCity],
          ),
          SectionHeader(l10n.workplaceTitle),
          _chips(
            values: Workplace.values,
            isSelected: _workplace.contains,
            onSelected: (v, on) => on ? _workplace.add(v) : _workplace.remove(v),
            label: (v) => v.label(l10n),
          ),
          SectionHeader(l10n.postedTitle),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final p in <PostedWithin?>[null, ...PostedWithin.values])
                ChoiceChip(
                  label: Text(p.label(l10n)),
                  selected: _posted == p,
                  onSelected: (_) => setState(() => _posted = p),
                ),
            ],
          ),
          SectionHeader(l10n.experienceTitle),
          _chips(
            values: Experience.values,
            isSelected: _experience.contains,
            onSelected: (v, on) => on ? _experience.add(v) : _experience.remove(v),
            label: (v) => v.label(l10n),
          ),
          SectionHeader(l10n.jobTypeTitle),
          _chips(
            values: JobType.values,
            isSelected: _jobType.contains,
            onSelected: (v, on) => on ? _jobType.add(v) : _jobType.remove(v),
            label: (v) => v.label(l10n),
          ),
          const SizedBox(height: 16),
          ResponsiveFieldPair(
            first: TextFormField(
              controller: _salary,
              decoration: InputDecoration(labelText: l10n.salaryMin),
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: intValidator,
            ),
            second: TextFormField(
              controller: _radius,
              decoration: InputDecoration(labelText: l10n.radiusKm),
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: intValidator,
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _exclude,
            decoration: InputDecoration(
              labelText: l10n.excludeWords,
              helperText: l10n.excludeWordsHelper,
              helperMaxLines: 2,
            ),
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 8),
          LabeledSlider(
            label: l10n.pagesToScrape(_pages),
            valueText: '$_pages',
            value: _pages.toDouble(),
            min: 1,
            max: 5,
            divisions: 4,
            onChanged: (v) => setState(() => _pages = v.round()),
          ),
          const SizedBox(height: 16),
          OverflowBar(
            alignment: MainAxisAlignment.end,
            spacing: 8,
            overflowSpacing: 8,
            overflowAlignment: OverflowBarAlignment.end,
            children: [
              TextButton(onPressed: _reset, child: Text(l10n.resetFilters)),
              FilledButton.icon(onPressed: _submit, icon: const Icon(Icons.search), label: Text(l10n.search)),
            ],
          ),
        ],
      ),
    );
  }
}
