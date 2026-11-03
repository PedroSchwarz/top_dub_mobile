import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/loading_card_list.dart';

/// Loading placeholder shaped like a [PlaceCard].
class PlaceCardSkeleton extends StatelessWidget {
  const PlaceCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;
    return SkeletonCard(
      media: const AspectRatio(aspectRatio: 16 / 10, child: SkeletonBox(radius: 0)),
      children: [
        SkeletonBox.line(context, text.titleLarge, widthFactor: 0.6),
        const SizedBox(height: AppSpacing.sm),
        SkeletonBox.line(context, text.bodySmall, widthFactor: 0.5),
        const SizedBox(height: AppSpacing.md),
        SkeletonBox.line(context, text.bodyMedium),
        SkeletonBox.line(context, text.bodyMedium, widthFactor: 0.7),
        const SizedBox(height: AppSpacing.lg),
        SkeletonBox.line(context, text.labelMedium, widthFactor: 0.45),
        const SizedBox(height: AppSpacing.sm),
        const SkeletonBox(height: 4, radius: AppRadii.pill),
      ],
    );
  }
}
