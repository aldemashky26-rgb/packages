import 'map_coordinate.dart';

/// Represents a camera position on the map
class MapCameraPosition {
  final MapCoordinate target;
  final double zoom;
  final double tilt;
  final double bearing;

  const MapCameraPosition({
    required this.target,
    this.zoom = 15.0,
    this.tilt = 0.0,
    this.bearing = 0.0,
  });

  MapCameraPosition copyWith({
    MapCoordinate? target,
    double? zoom,
    double? tilt,
    double? bearing,
  }) {
    return MapCameraPosition(
      target: target ?? this.target,
      zoom: zoom ?? this.zoom,
      tilt: tilt ?? this.tilt,
      bearing: bearing ?? this.bearing,
    );
  }

  @override
  String toString() =>
      'MapCameraPosition(target: $target, zoom: $zoom, tilt: $tilt, bearing: $bearing)';
}
