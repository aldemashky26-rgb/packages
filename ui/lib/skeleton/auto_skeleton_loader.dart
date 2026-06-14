import 'package:flutter/material.dart';
import 'package:ui/skeleton/skeleton_exception.dart';
import 'package:ui/skeleton/skeleton_shimmer.dart';

/// A widget that automatically converts its child into a skeleton loader
/// when loading is active.
///
/// This widget wraps the child widget and applies a skeleton/shimmer effect
/// when [isLoading] is true. It automatically converts the UI into a
/// skeleton-like appearance without requiring manual skeleton design.
///
/// Example usage:
/// ```dart
/// AutoSkeletonLoader(
///   isLoading: isLoading,
///   child: YourScreen(),
/// )
/// ```
class AutoSkeletonLoader extends StatelessWidget {
  /// Whether the skeleton loader should be shown.
  final bool isLoading;

  /// The child widget to convert to skeleton when loading.
  final Widget child;

  /// The base color for the skeleton effect (darker color).
  ///
  /// Defaults to `Color(0xFFE0E0E0)` (light gray).
  final Color baseColor;

  /// The highlight color for the shimmer effect (lighter color).
  ///
  /// Defaults to `Color(0xFFF5F5F5)` (lighter gray).
  final Color highlightColor;

  /// The duration of one shimmer animation cycle.
  ///
  /// Defaults to `Duration(milliseconds: 1500)`.
  final Duration shimmerDuration;

  /// The direction of the shimmer animation.
  ///
  /// Defaults to `ShimmerDirection.ltr` (left to right).
  final ShimmerDirection shimmerDirection;

  /// The opacity to apply to the child when loading.
  ///
  /// Defaults to `0.6`. Lower values make the skeleton effect more prominent.
  final double opacity;

  /// Whether to disable user interaction when loading.
  ///
  /// Defaults to `true`. When true, the child will not respond to user
  /// interactions while loading.
  final bool ignorePointer;

  /// Creates an [AutoSkeletonLoader] widget.
  ///
  /// [isLoading] determines whether to show the skeleton effect.
  /// [child] is the widget to convert to skeleton when loading.
  const AutoSkeletonLoader({
    super.key,
    required this.isLoading,
    required this.child,
    this.baseColor = const Color(0xFFE0E0E0),
    this.highlightColor = const Color(0xFFF5F5F5),
    this.shimmerDuration = const Duration(milliseconds: 1500),
    this.shimmerDirection = ShimmerDirection.ltr,
    this.opacity = 0.6,
    this.ignorePointer = true,
  }) : assert(
         opacity >= 0.0 && opacity <= 1.0,
         'Opacity must be between 0.0 and 1.0',
       );

  @override
  Widget build(BuildContext context) {
    if (!isLoading) {
      return child;
    }

    try {
      return IgnorePointer(
        ignoring: ignorePointer,
        child: SkeletonShimmer(
          baseColor: baseColor,
          highlightColor: highlightColor,
          duration: shimmerDuration,
          direction: shimmerDirection,
          child: ColorFiltered(
            colorFilter: ColorFilter.mode(Colors.grey, BlendMode.saturation),
            child: Opacity(opacity: opacity, child: child),
          ),
        ),
      );
    } catch (e) {
      throw SkeletonException(
        message: 'Failed to create skeleton loader',
        originalError: e,
      );
    }
  }
}
