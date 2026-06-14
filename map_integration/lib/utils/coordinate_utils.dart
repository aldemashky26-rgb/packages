import 'dart:math';
import '../models/models.index.dart';

/// Utility class for coordinate calculations
class CoordinateUtils {
  CoordinateUtils._();

  /// Calculate distance between two coordinates in meters
  /// Uses Haversine formula
  static double calculateDistance(
    MapCoordinate start,
    MapCoordinate end,
  ) {
    const earthRadius = 6371000.0; // meters

    final lat1 = _degreesToRadians(start.latitude);
    final lat2 = _degreesToRadians(end.latitude);
    final deltaLat = _degreesToRadians(end.latitude - start.latitude);
    final deltaLng = _degreesToRadians(end.longitude - start.longitude);

    final a = sin(deltaLat / 2) * sin(deltaLat / 2) +
        cos(lat1) * cos(lat2) * sin(deltaLng / 2) * sin(deltaLng / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c;
  }

  /// Calculate bearing between two coordinates in degrees (0-360)
  static double calculateBearing(
    MapCoordinate start,
    MapCoordinate end,
  ) {
    final lat1 = _degreesToRadians(start.latitude);
    final lat2 = _degreesToRadians(end.latitude);
    final deltaLng = _degreesToRadians(end.longitude - start.longitude);

    final y = sin(deltaLng) * cos(lat2);
    final x = cos(lat1) * sin(lat2) -
        sin(lat1) * cos(lat2) * cos(deltaLng);

    final bearing = atan2(y, x);
    return (_radiansToDegrees(bearing) + 360) % 360;
  }

  /// Calculate midpoint between two coordinates
  static MapCoordinate calculateMidpoint(
    MapCoordinate start,
    MapCoordinate end,
  ) {
    final lat1 = _degreesToRadians(start.latitude);
    final lng1 = _degreesToRadians(start.longitude);
    final lat2 = _degreesToRadians(end.latitude);
    final deltaLng = _degreesToRadians(end.longitude - start.longitude);

    final bx = cos(lat2) * cos(deltaLng);
    final by = cos(lat2) * sin(deltaLng);

    final lat3 = atan2(
      sin(lat1) + sin(lat2),
      sqrt((cos(lat1) + bx) * (cos(lat1) + bx) + by * by),
    );

    final lng3 = lng1 + atan2(by, cos(lat1) + bx);

    return MapCoordinate(
      latitude: _radiansToDegrees(lat3),
      longitude: _radiansToDegrees(lng3),
    );
  }

  /// Calculate bounding box for a list of coordinates
  static MapBounds calculateBounds(List<MapCoordinate> coordinates) {
    if (coordinates.isEmpty) {
      throw ArgumentError('Coordinates list cannot be empty');
    }

    double minLat = coordinates.first.latitude;
    double maxLat = coordinates.first.latitude;
    double minLng = coordinates.first.longitude;
    double maxLng = coordinates.first.longitude;

    for (final coord in coordinates) {
      if (coord.latitude < minLat) minLat = coord.latitude;
      if (coord.latitude > maxLat) maxLat = coord.latitude;
      if (coord.longitude < minLng) minLng = coord.longitude;
      if (coord.longitude > maxLng) maxLng = coord.longitude;
    }

    return MapBounds(
      southwest: MapCoordinate(latitude: minLat, longitude: minLng),
      northeast: MapCoordinate(latitude: maxLat, longitude: maxLng),
    );
  }

  /// Move coordinate by distance and bearing
  static MapCoordinate moveCoordinate(
    MapCoordinate start,
    double distanceInMeters,
    double bearingInDegrees,
  ) {
    const earthRadius = 6371000.0; // meters

    final lat1 = _degreesToRadians(start.latitude);
    final lng1 = _degreesToRadians(start.longitude);
    final bearing = _degreesToRadians(bearingInDegrees);
    final angularDistance = distanceInMeters / earthRadius;

    final lat2 = asin(
      sin(lat1) * cos(angularDistance) +
          cos(lat1) * sin(angularDistance) * cos(bearing),
    );

    final lng2 = lng1 +
        atan2(
          sin(bearing) * sin(angularDistance) * cos(lat1),
          cos(angularDistance) - sin(lat1) * sin(lat2),
        );

    return MapCoordinate(
      latitude: _radiansToDegrees(lat2),
      longitude: _radiansToDegrees(lng2),
    );
  }

  static double _degreesToRadians(double degrees) => degrees * pi / 180;
  static double _radiansToDegrees(double radians) => radians * 180 / pi;
}
