import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/theme/theme_context.dart';
import 'package:top_dub/core/design_system/tokens/dimension_tokens.dart';

/// Sweeps a soft highlight across its [SkeletonBox] descendants.
///
/// Hidden from screen readers: pair it with a visible or live-region loading
/// message. Holds still when the user asked for reduced motion.
class Shimmer extends StatefulWidget {
  const Shimmer({required this.child, super.key});

  final Widget child;

  static const period = Duration(milliseconds: 1400);

  @override
  State<Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: Shimmer.period);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final base = palette.surfaceSunken;
    final highlight = Color.lerp(base, palette.surfaceRaised, 0.7)!;
    return ExcludeSemantics(
      child: AnimatedBuilder(
        animation: _controller,
        child: widget.child,
        builder: (context, child) => ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) => LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [base, highlight, base],
            stops: const [0.35, 0.5, 0.65],
            transform: _Slide(_controller.value),
          ).createShader(bounds),
          child: child,
        ),
      ),
    );
  }
}

/// Moves the gradient from fully left of the bounds to fully right.
class _Slide extends GradientTransform {
  const _Slide(this.t);

  final double t;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) =>
      Matrix4.translationValues(bounds.width * (t * 2 - 1), 0, 0);
}

/// A placeholder block. Inside a [Shimmer] its color is replaced by the sweep.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({this.width, this.height, this.radius = AppRadii.sm, super.key});

  /// A block the size of one line of [style], scaled with the user's text size.
  /// [widthFactor] is the share of the available width it takes.
  static Widget line(BuildContext context, TextStyle? style, {double widthFactor = 1}) {
    final size = style?.fontSize ?? 14;
    final lineHeight = size * (style?.height ?? 1.4);
    final scaled = MediaQuery.textScalerOf(context).scale(size);
    // Pad to the line's height so skeletons occupy the same space as the text.
    return Padding(
      padding: EdgeInsets.symmetric(vertical: (MediaQuery.textScalerOf(context).scale(lineHeight) - scaled) / 2),
      child: FractionallySizedBox(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: widthFactor,
        child: SkeletonBox(height: scaled, radius: AppRadii.xs),
      ),
    );
  }

  final double? width;
  final double? height;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(color: context.palette.surfaceSunken, borderRadius: BorderRadius.circular(radius)),
  );
}
