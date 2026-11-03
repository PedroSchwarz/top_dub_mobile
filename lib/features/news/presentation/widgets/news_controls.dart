import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/news/presentation/widgets/news_labels.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// Region switch and headline filter, side by side when there's room.
class NewsControls extends StatelessWidget {
  const NewsControls({
    required this.scope,
    required this.filterController,
    required this.onScopeChanged,
    required this.onFilterSubmitted,
    super.key,
  });

  final NewsScope scope;

  /// Owned by the page so typed text survives rebuilds.
  final TextEditingController filterController;
  final ValueChanged<NewsScope> onScopeChanged;

  /// Called with the trimmed text on submit, and with '' when cleared.
  final ValueChanged<String> onFilterSubmitted;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final scopes = Semantics(
      label: l10n.newsScopeLabel,
      container: true,
      child: SegmentedButton<NewsScope>(
        showSelectedIcon: false,
        segments: [
          for (final s in NewsScope.values)
            ButtonSegment(
              value: s,
              label: Text(s.label(l10n)),
              icon: Icon(s == NewsScope.dublin ? Icons.location_city_rounded : Icons.public_rounded),
            ),
        ],
        selected: {scope},
        onSelectionChanged: (s) => onScopeChanged(s.single),
      ),
    );

    final filter = ValueListenableBuilder(
      valueListenable: filterController,
      builder: (context, value, _) => TextField(
        controller: filterController,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          labelText: l10n.newsFilterLabel,
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: value.text.isEmpty
              ? null
              : IconButton(
                  icon: const Icon(Icons.close_rounded),
                  tooltip: l10n.newsClearFilter,
                  onPressed: () {
                    filterController.clear();
                    onFilterSubmitted('');
                  },
                ),
        ),
        onSubmitted: (text) => onFilterSubmitted(text.trim()),
      ),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.sm),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Side by side only when both fit at the current text size.
          final wide = constraints.maxWidth >= MediaQuery.textScalerOf(context).scale(640);
          if (wide) {
            return Row(
              children: [
                scopes,
                const SizedBox(width: AppSpacing.lg),
                Expanded(child: filter),
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              scopes,
              const SizedBox(height: AppSpacing.md),
              filter,
            ],
          );
        },
      ),
    );
  }
}
