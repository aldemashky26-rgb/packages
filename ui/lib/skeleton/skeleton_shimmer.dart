import 'package:flutter/material.dart';

/// A shimmer effect widget that creates an animated gradient overlay.
///
/// This widget creates a shimmer animation effect that can be used
/// to indicate loading states. It uses a linear gradient that moves
/// across the widget continuously.
class SkeletonShimmer extends StatefulWidget {
  /// The child widget to apply the shimmer effect to.
  final Widget child;

  /// The base color for the shimmer effect (darker color).
  final Color baseColor;

  /// The highlight color for the shimmer effect (lighter color).
  final Color highlightColor;

  /// The duration of one shimmer animation cycle.
  final Duration duration;

  /// The direction of the shimmer animation.
  final ShimmerDirection direction;

  /// Creates a [SkeletonShimmer] widget.
  ///
  /// [baseColor] defaults to `Color(0xFFE0E0E0)` (light gray).
  /// [highlightColor] defaults to `Color(0xFFF5F5F5)` (lighter gray).
  /// [duration] defaults to `Duration(milliseconds: 1500)`.
  /// [direction] defaults to `ShimmerDirection.ltr` (left to right).
  const SkeletonShimmer({
    super.key,
    required this.child,
    this.baseColor = const Color(0xFFE0E0E0),
    this.highlightColor = const Color(0xFFF5F5F5),
    this.duration = const Duration(milliseconds: 1500),
    this.direction = ShimmerDirection.ltr,
  });

  @override
  State<SkeletonShimmer> createState() => _SkeletonShimmerState();
}

class _SkeletonShimmerState extends State<SkeletonShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: widget.direction.begin,
              end: widget.direction.end,
              colors: [
                widget.baseColor,
                widget.highlightColor,
                widget.baseColor,
              ],
              stops: [0.0, _controller.value, 1.0],
            ).createShader(bounds);
          },
          blendMode: BlendMode.srcATop,
          child: widget.child,
        );
      },
    );
  }
}

/// Direction of the shimmer animation.
enum ShimmerDirection {
  /// Left to right shimmer.
  ltr,

  /// Right to left shimmer.
  rtl,

  /// Top to bottom shimmer.
  ttb,

  /// Bottom to top shimmer.
  btt,
}

extension ShimmerDirectionExtension on ShimmerDirection {
  /// Gets the begin alignment for the gradient.
  AlignmentGeometry get begin {
    return switch (this) {
      ShimmerDirection.ltr => Alignment.centerLeft,
      ShimmerDirection.rtl => Alignment.centerRight,
      ShimmerDirection.ttb => Alignment.topCenter,
      ShimmerDirection.btt => Alignment.bottomCenter,
    };
  }

  /// Gets the end alignment for the gradient.
  AlignmentGeometry get end {
    return switch (this) {
      ShimmerDirection.ltr => Alignment.centerRight,
      ShimmerDirection.rtl => Alignment.centerLeft,
      ShimmerDirection.ttb => Alignment.bottomCenter,
      ShimmerDirection.btt => Alignment.topCenter,
    };
  }
}
