import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/responsive_card_list.dart';

/// First-load state for a card list: skeleton cards laid out exactly like the
/// real results, under a spoken loading message.
class LoadingCardList extends StatelessWidget {
  const LoadingCardList({
    required this.message,
    required this.skeleton,
    this.hint,
    this.count = 6,
    this.maxItemWidth = 440,
    super.key,
  });

  final String message;
  final String? hint;

  /// One placeholder card (usually a [SkeletonCard]); repeated [count] times.
  final Widget skeleton;
  final int count;
  final double maxItemWidth;

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;
    return ResponsiveCardList(
      maxItemWidth: maxItemWidth,
      header: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // liveRegion: screen readers announce the status without moving focus.
          Semantics(liveRegion: true, child: Text(message, style: text.titleMedium)),
          if (hint != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(hint!, style: text.bodySmall?.copyWith(color: context.palette.textMuted)),
          ],
        ],
      ),
      itemCount: count,
      itemBuilder: (_, _) => skeleton,
    );
  }
}

/// The outline every skeleton card shares: the real card's shape, no content.
class SkeletonCard extends StatelessWidget {
  const SkeletonCard({required this.children, this.media, super.key});

  /// Placeholder for a photo, drawn edge to edge at the top.
  final Widget? media;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
    // The shimmer sits inside the card so only the placeholder blocks sweep, not the card surface.
    child: Shimmer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ?media,
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
          ),
        ],
      ),
    ),
  );
}
