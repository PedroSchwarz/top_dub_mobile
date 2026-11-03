import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// Quick job search: jobs need keywords, so the home tab offers a search box
/// instead of a preview, and hands the query to the Jobs tab.
class JobSearchCard extends StatefulWidget {
  const JobSearchCard({required this.onSearch, super.key});

  final ValueChanged<String> onSearch;

  @override
  State<JobSearchCard> createState() => _JobSearchCardState();
}

class _JobSearchCardState extends State<JobSearchCard> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final query = _controller.text.trim();
    if (query.isNotEmpty) widget.onSearch(query);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final text = context.textStyles;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                ExcludeSemantics(
                  child: Container(
                    width: AppSizes.avatar,
                    height: AppSizes.avatar,
                    decoration: BoxDecoration(
                      color: palette.surfaceSunken,
                      borderRadius: BorderRadius.circular(AppRadii.md),
                    ),
                    child: Icon(Icons.work_outline_rounded, size: AppSizes.iconMd, color: palette.textPrimary),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(header: true, child: Text(l10n.homeFindJob, style: text.titleMedium)),
                      Text(l10n.homeFindJobHint, style: text.bodySmall?.copyWith(color: palette.textMuted)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _submit(),
              decoration: InputDecoration(
                labelText: l10n.jobKeywords,
                hintText: l10n.homeJobExample,
                prefixIcon: const Icon(Icons.search_rounded),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ValueListenableBuilder(
              valueListenable: _controller,
              builder: (context, value, _) =>
                  FilledButton(onPressed: value.text.trim().isEmpty ? null : _submit, child: Text(l10n.search)),
            ),
          ],
        ),
      ),
    );
  }
}
