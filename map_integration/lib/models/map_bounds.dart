import 'package:flutter/foundation.dart';

import 'map_coordinate.dart';

/// Represents a geographic bounding box
@immutable
class MapBounds {
  /// Southwest corner of the bounding box
  final MapCoordinate southwest;

  /// Northeast corner of the bounding box
  final MapCoordinate northeast;

  const MapBounds({
    required this.southwest,
    required this.northeast,
  });

  /// Calculate center of the bounds
  MapCoordinate get center {
    final centerLat = (southwest.latitude + northeast.latitude) / 2;
    final centerLng = (southwest.longitude + northeast.longitude) / 2;
    return MapCoordinate(latitude: centerLat, longitude: centerLng);
  }

  /// Check if coordinate is within bounds
  bool contains(MapCoordinate coordinate) {
    return coordinate.latitude >= southwest.latitude &&
        coordinate.latitude <= northeast.latitude &&
        coordinate.longitude >= southwest.longitude &&
        coordinate.longitude <= northeast.longitude;
  }

  /// Extend bounds to include a coordinate
  MapBounds extend(MapCoordinate coordinate) {
    return MapBounds(
      southwest: MapCoordinate(
        latitude: coordinate.latitude < southwest.latitude
            ? coordinate.latitude
            : southwest.latitude,
        longitude: coordinate.longitude < southwest.longitude
            ? coordinate.longitude
            : southwest.longitude,
      ),
      northeast: MapCoordinate(
        latitude: coordinate.latitude > northeast.latitude
            ? coordinate.latitude
            : northeast.latitude,
        longitude: coordinate.longitude > northeast.longitude
            ? coordinate.longitude
            : northeast.longitude,
      ),
    );
  }

  /// Union of two bounds
  MapBounds union(MapBounds other) {
    return MapBounds(
      southwest: MapCoordinate(
        latitude: other.southwest.latitude < southwest.latitude
            ? other.southwest.latitude
            : southwest.latitude,
        longitude: other.southwest.longitude < southwest.longitude
            ? other.southwest.longitude
            : southwest.longitude,
      ),
      northeast: MapCoordinate(
        latitude: other.northeast.latitude > northeast.latitude
            ? other.northeast.latitude
            : northeast.latitude,
        longitude: other.northeast.longitude > northeast.longitude
            ? other.northeast.longitude
            : northeast.longitude,
      ),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MapBounds &&
          runtimeType == other.runtimeType &&
          southwest == other.southwest &&
          northeast == other.northeast;

  @override
  int get hashCode => southwest.hashCode ^ northeast.hashCode;

  @override
  String toString() => 'MapBounds(sw: $southwest, ne: $northeast)';
}
