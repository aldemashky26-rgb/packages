import 'package:flutter/material.dart';

import 'map_coordinate.dart';

/// Polyline cap type
enum PolylineCap {
  butt,
  round,
  square,
}

/// Polyline joint type
enum PolylineJoint {
  miter,
  bevel,
  round,
}

/// Represents a polyline on the map
@immutable
class MapPolylineData {
  /// Unique identifier for the polyline
  final String id;

  /// List of points forming the polyline
  final List<MapCoordinate> points;

  /// Line color
  final Color color;

  /// Line width in logical pixels
  final double width;

  /// Whether to draw geodesic segments
  final bool geodesic;

  /// Dash pattern (list of dash/gap lengths)
  final List<int>? pattern;

  /// Whether the polyline is visible
  final bool visible;

  /// Z-index for polyline ordering
  final double zIndex;

  /// Cap style for line ends
  final PolylineCap startCap;
  final PolylineCap endCap;

  /// Joint type at polyline vertices
  final PolylineJoint jointType;

  /// Callback when polyline is tapped
  final VoidCallback? onTap;

  const MapPolylineData({
    required this.id,
    required this.points,
    this.color = Colors.blue,
    this.width = 5.0,
    this.geodesic = false,
    this.pattern,
    this.visible = true,
    this.zIndex = 0.0,
    this.startCap = PolylineCap.round,
    this.endCap = PolylineCap.round,
    this.jointType = PolylineJoint.round,
    this.onTap,
  });

  /// Creates a copy with updated fields
  MapPolylineData copyWith({
    String? id,
    List<MapCoordinate>? points,
    Color? color,
    double? width,
    bool? geodesic,
    List<int>? pattern,
    bool? visible,
    double? zIndex,
    PolylineCap? startCap,
    PolylineCap? endCap,
    PolylineJoint? jointType,
    VoidCallback? onTap,
  }) {
    return MapPolylineData(
      id: id ?? this.id,
      points: points ?? this.points,
      color: color ?? this.color,
      width: width ?? this.width,
      geodesic: geodesic ?? this.geodesic,
      pattern: pattern ?? this.pattern,
      visible: visible ?? this.visible,
      zIndex: zIndex ?? this.zIndex,
      startCap: startCap ?? this.startCap,
      endCap: endCap ?? this.endCap,
      jointType: jointType ?? this.jointType,
      onTap: onTap ?? this.onTap,
    );
  }

  /// Get the total number of points
  int get pointCount => points.length;

  /// Check if polyline is empty
  bool get isEmpty => points.isEmpty;

  /// Check if polyline is not empty
  bool get isNotEmpty => points.isNotEmpty;

  /// Get the first point (origin)
  MapCoordinate? get origin => points.isNotEmpty ? points.first : null;

  /// Get the last point (destination)
  MapCoordinate? get destination => points.isNotEmpty ? points.last : null;
}
