import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';

/// Two fields side by side, stacked when the space (scaled by text size) is too narrow.
/// Keeps forms usable at 200% text without overflow.
class ResponsiveFieldPair extends StatelessWidget {
  const ResponsiveFieldPair({required this.first, required this.second, super.key});

  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth / textScale >= 300) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: first),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: second),
            ],
          );
        }
        return Column(
          children: [
            first,
            const SizedBox(height: AppSpacing.md),
            second,
          ],
        );
      },
    );
  }
}

/// A section heading that screen readers expose as a header (jump-by-heading navigation).
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.text, {this.style, this.description, super.key});

  final String text;
  final TextStyle? style;

  /// Optional muted line under the heading.
  final String? description;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.xxl, bottom: AppSpacing.md),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text(text, style: style ?? context.textStyles.titleSmall)),
        if (description != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(description!, style: context.textStyles.bodySmall?.copyWith(color: context.palette.textMuted)),
        ],
      ],
    ),
  );
}

/// Layout for a filters form: a title, a scrolling body and an action bar
/// pinned to the bottom so "Search" is always one tap away.
class FiltersLayout extends StatelessWidget {
  const FiltersLayout({
    required this.title,
    required this.children,
    required this.actions,
    this.scrollController,
    super.key,
  });

  final String title;
  final List<Widget> children;
  final List<Widget> actions;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(AppSpacing.xl, AppSpacing.sm, AppSpacing.xl, AppSpacing.xxl),
              children: [
                Semantics(header: true, child: Text(title, style: context.textStyles.headlineSmall)),
                const SizedBox(height: AppSpacing.lg),
                ...children,
              ],
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: palette.border)),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.md),
                child: OverflowBar(
                  alignment: MainAxisAlignment.spaceBetween,
                  spacing: AppSpacing.sm,
                  overflowSpacing: AppSpacing.sm,
                  overflowAlignment: OverflowBarAlignment.end,
                  children: actions,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A slider whose visible label is also its spoken name.
class LabeledSlider extends StatelessWidget {
  const LabeledSlider({
    required this.label,
    required this.valueText,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 1,
    this.divisions,
    this.helper,
    super.key,
  });

  final String label;
  final String valueText;
  final String? helper;
  final double value;
  final double min;
  final double max;
  final int? divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;
    // One node: the label text joins the slider, which keeps its increase/decrease actions.
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(label, style: text.bodyMedium)),
              const SizedBox(width: AppSpacing.sm),
              ExcludeSemantics(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xxs),
                  decoration: BoxDecoration(
                    color: context.palette.surfaceSunken,
                    borderRadius: BorderRadius.circular(AppRadii.xs + 2),
                  ),
                  child: Text(valueText, style: text.labelMedium.tabular),
                ),
              ),
            ],
          ),
          Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            divisions: divisions,
            label: valueText,
            semanticFormatterCallback: (_) => valueText,
            onChanged: onChanged,
          ),
          if (helper != null) Text(helper!, style: text.bodySmall?.copyWith(color: context.palette.textMuted)),
        ],
      ),
    );
  }
}

/// Parses an optional, non-negative whole number. Returns (value, isValid).
(int?, bool) parseOptionalInt(String raw) {
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return (null, true);
  final value = int.tryParse(trimmed);
  return (value, value != null && value >= 0);
}
