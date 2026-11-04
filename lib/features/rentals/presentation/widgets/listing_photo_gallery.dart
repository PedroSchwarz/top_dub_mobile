import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/a11y.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_card.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// Swipeable 16:9 gallery of every listing photo, with previous/next buttons
/// (mouse users can't swipe) and a "3 / 17" counter.
class ListingPhotoGallery extends StatefulWidget {
  const ListingPhotoGallery({required this.photos, required this.address, super.key});

  final List<String> photos;

  /// Used in each photo's screen-reader label.
  final String address;

  @override
  State<ListingPhotoGallery> createState() => _ListingPhotoGalleryState();
}

class _ListingPhotoGalleryState extends State<ListingPhotoGallery> {
  final _controller = CarouselController();
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_syncIndex);
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_syncIndex)
      ..dispose();
    super.dispose();
  }

  /// Each photo fills the viewport, so the current one is offset / width.
  void _syncIndex() {
    final position = _controller.position;
    if (!position.hasViewportDimension || position.viewportDimension == 0) return;
    final index = (position.pixels / position.viewportDimension).round().clamp(0, widget.photos.length - 1);
    if (index != _index) setState(() => _index = index);
  }

  void _go(int index) {
    final duration = motion(context, AppMotion.slow);
    if (duration == Duration.zero) {
      _controller.jumpTo(index * _controller.position.viewportDimension);
    } else {
      _controller.animateToItem(index, duration: duration, curve: AppMotion.standard);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final photos = widget.photos;
    final count = photos.length;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.xl),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CarouselView.weighted(
              controller: _controller,
              enableSplash: false,
              itemSnapping: true,
              flexWeights: [1],
              children: List.generate(
                count,
                (i) => ListingPhoto(
                  url: photos[i],
                  semanticLabel: count == 1
                      ? l10n.listingPhoto(widget.address)
                      : l10n.listingPhotoOf(i + 1, count, widget.address),
                ),
              ),
            ),
            if (count > 1) ...[
              PositionedDirectional(
                start: AppSpacing.sm,
                top: 0,
                bottom: 0,
                child: Center(
                  child: _OverlayButton(
                    icon: Icons.chevron_left_rounded,
                    tooltip: l10n.previousPhoto,
                    onPressed: _index > 0 ? () => _go(_index - 1) : null,
                  ),
                ),
              ),
              PositionedDirectional(
                end: AppSpacing.sm,
                top: 0,
                bottom: 0,
                child: Center(
                  child: _OverlayButton(
                    icon: Icons.chevron_right_rounded,
                    tooltip: l10n.nextPhoto,
                    onPressed: _index < count - 1 ? () => _go(_index + 1) : null,
                  ),
                ),
              ),
              PositionedDirectional(
                end: AppSpacing.md,
                bottom: AppSpacing.md,
                // Each photo's label already says "Photo 3 of 17".
                child: ExcludeSemantics(
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: _scrim, borderRadius: BorderRadius.circular(AppRadii.pill)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
                      child: Text(
                        '${_index + 1} / $count',
                        style: context.textStyles.labelMedium?.copyWith(color: Colors.white).tabular,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Dark translucent backing so overlay controls stay legible on any photo.
const _scrim = Color(0x8C000000);

class _OverlayButton extends StatelessWidget {
  const _OverlayButton({required this.icon, required this.tooltip, required this.onPressed});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    opacity: onPressed == null ? 0 : 1,
    duration: motion(context, AppMotion.fast),
    child: ExcludeSemantics(
      excluding: onPressed == null, // hidden at the ends, so hide it from screen readers too
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        icon: Icon(icon),
        style: IconButton.styleFrom(
          backgroundColor: _scrim,
          foregroundColor: Colors.white,
          disabledBackgroundColor: Colors.transparent,
        ),
      ),
    ),
  );
}
