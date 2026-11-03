import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';

/// A lazily built list that lays cards out in as many columns as fit [maxItemWidth].
///
/// Unlike a GridView it never fixes item heights: each row is as tall as its tallest
/// card, so text can scale to 200% without clipping.
class ResponsiveCardList extends StatelessWidget {
  const ResponsiveCardList({
    required this.itemCount,
    required this.itemBuilder,
    this.header,
    this.maxItemWidth = 440,
    this.spacing = AppSpacing.lg,
    this.padding = const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.xl, AppSpacing.lg, AppSpacing.xxxl),
    super.key,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final Widget? header;
  final double maxItemWidth;
  final double spacing;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth - padding.horizontal;
        final columns = math.max(1, ((width + spacing) / (maxItemWidth + spacing)).ceil()).clamp(1, 4);
        final rows = (itemCount / columns).ceil();
        final offset = header == null ? 0 : 1;

        return ListView.builder(
          // Pull to refresh must work even when the cards fit on screen.
          physics: const AlwaysScrollableScrollPhysics(),
          padding: padding,
          itemCount: rows + offset,
          itemBuilder: (context, index) {
            if (header != null && index == 0) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xl),
                child: header,
              );
            }
            final row = index - offset;
            final start = row * columns;
            return Padding(
              padding: EdgeInsets.only(bottom: spacing),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var c = 0; c < columns; c++) ...[
                    if (c > 0) SizedBox(width: spacing),
                    Expanded(child: start + c < itemCount ? itemBuilder(context, start + c) : const SizedBox.shrink()),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }
}
