import 'package:flutter/material.dart';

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
            children: [Expanded(child: first), const SizedBox(width: 12), Expanded(child: second)],
          );
        }
        return Column(children: [first, const SizedBox(height: 12), second]);
      },
    );
  }
}

/// A section heading that screen readers expose as a header (jump-by-heading navigation).
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.text, {this.style, super.key});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 16, bottom: 8),
    child: Semantics(
      header: true,
      child: Text(text, style: style ?? Theme.of(context).textTheme.titleSmall),
    ),
  );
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
    final text = Theme.of(context).textTheme;
    // One node: the label text joins the slider, which keeps its increase/decrease actions.
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(label, style: text.bodyMedium)),
              const SizedBox(width: 8),
              ExcludeSemantics(child: Text(valueText, style: text.labelLarge)),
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
          if (helper != null) Text(helper!, style: text.bodySmall),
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
