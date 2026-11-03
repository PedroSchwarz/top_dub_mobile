import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/a11y.dart';

/// A remote photo, cached on disk, that fades in and falls back to a quiet placeholder.
/// Decorative by default: pass [semanticLabel] only when the photo adds information.
class NetworkPhoto extends StatelessWidget {
  const NetworkPhoto({required this.url, this.placeholderIcon = Icons.image_outlined, this.semanticLabel, super.key});

  final String url;
  final IconData placeholderIcon;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final placeholder = ColoredBox(
      color: palette.surfaceSunken,
      child: Center(
        child: Icon(placeholderIcon, size: AppSizes.iconXl, color: palette.textMuted),
      ),
    );
    final image = ExcludeSemantics(
      child: CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.cover,
        fadeInDuration: motion(context, AppMotion.slow),
        fadeOutDuration: motion(context, AppMotion.fast),
        fadeInCurve: AppMotion.standard,
        placeholder: (_, _) => placeholder,
        errorWidget: (_, _, _) => placeholder,
      ),
    );
    return semanticLabel == null ? image : Semantics(image: true, label: semanticLabel, child: image);
  }
}
