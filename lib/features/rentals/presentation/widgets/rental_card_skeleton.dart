import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/loading_card_list.dart';

/// Loading placeholder shaped like a [RentalCard].
class RentalCardSkeleton extends StatelessWidget {
  const RentalCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;
    Widget meter() => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SkeletonBox.line(context, text.labelMedium, widthFactor: 0.6),
          const SizedBox(height: AppSpacing.xs + 2),
          const SkeletonBox(height: 4, radius: AppRadii.pill),
        ],
      ),
    );
    return SkeletonCard(
      media: const AspectRatio(aspectRatio: 16 / 10, child: SkeletonBox(radius: 0)),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SkeletonBox.line(context, text.titleLarge, widthFactor: 0.5),
                  const SizedBox(height: AppSpacing.xxs),
                  SkeletonBox.line(context, text.bodyMedium, widthFactor: 0.9),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            const SkeletonBox(width: 52, height: 48, radius: AppRadii.md),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        SkeletonBox.line(context, text.bodySmall, widthFactor: 0.75),
        const SizedBox(height: AppSpacing.xxl + AppSpacing.sm),
        Row(
          children: [
            meter(),
            const SizedBox(width: AppSpacing.lg),
            meter(),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            meter(),
            const SizedBox(width: AppSpacing.lg),
            meter(),
          ],
        ),
      ],
    );
  }
}
