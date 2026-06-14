import 'package:flutter/material.dart';

import 'map_coordinate.dart';

/// Represents a marker on the map
@immutable
class MapMarkerData {
  /// Unique identifier for the marker
  final String id;

  /// Geographic position of the marker
  final MapCoordinate position;

  /// Title shown in info window
  final String? title;

  /// Snippet shown in info window below title
  final String? snippet;

  /// Custom icon for the marker
  final MapMarkerIcon? icon;

  /// Rotation angle in degrees
  final double? rotation;

  /// Anchor point for the marker (0,0 = top-left, 1,1 = bottom-right)
  final Offset anchor;

  /// Whether the marker can be dragged
  final bool draggable;

  /// Whether the marker is visible
  final bool visible;

  /// Z-index for marker ordering
  final double zIndex;

  /// Callback when marker is tapped
  final VoidCallback? onTap;

  /// Callback when marker drag starts
  final void Function(MapCoordinate)? onDragStart;

  /// Callback when marker drag ends
  final void Function(MapCoordinate)? onDragEnd;

  const MapMarkerData({
    required this.id,
    required this.position,
    this.title,
    this.snippet,
    this.icon,
    this.rotation,
    this.anchor = const Offset(0.5, 1.0),
    this.draggable = false,
    this.visible = true,
    this.zIndex = 0.0,
    this.onTap,
    this.onDragStart,
    this.onDragEnd,
  });

  /// Creates a copy with updated fields
  MapMarkerData copyWith({
    String? id,
    MapCoordinate? position,
    String? title,
    String? snippet,
    MapMarkerIcon? icon,
    double? rotation,
    Offset? anchor,
    bool? draggable,
    bool? visible,
    double? zIndex,
    VoidCallback? onTap,
    void Function(MapCoordinate)? onDragStart,
    void Function(MapCoordinate)? onDragEnd,
  }) {
    return MapMarkerData(
      id: id ?? this.id,
      position: position ?? this.position,
      title: title ?? this.title,
      snippet: snippet ?? this.snippet,
      icon: icon ?? this.icon,
      rotation: rotation ?? this.rotation,
      anchor: anchor ?? this.anchor,
      draggable: draggable ?? this.draggable,
      visible: visible ?? this.visible,
      zIndex: zIndex ?? this.zIndex,
      onTap: onTap ?? this.onTap,
      onDragStart: onDragStart ?? this.onDragStart,
      onDragEnd: onDragEnd ?? this.onDragEnd,
    );
  }
}

/// Marker icon configuration
@immutable
class MapMarkerIcon {
  /// Asset path for custom icon
  final String? assetPath;

  /// Icon data for using Material icons
  final IconData? iconData;

  /// Icon color
  final Color? color;

  /// Icon size in logical pixels
  final double size;

  const MapMarkerIcon({
    this.assetPath,
    this.iconData,
    this.color,
    this.size = 48.0,
  });

  /// Default marker icon
  static const MapMarkerIcon defaultMarker = MapMarkerIcon(
    iconData: Icons.location_on,
    color: Colors.red,
  );

  /// Create from asset path
  factory MapMarkerIcon.asset(String path, {double size = 48.0}) =>
      MapMarkerIcon(assetPath: path, size: size);

  /// Create from icon data
  factory MapMarkerIcon.icon(
    IconData icon, {
    Color color = Colors.red,
    double size = 48.0,
  }) =>
      MapMarkerIcon(iconData: icon, color: color, size: size);
}
