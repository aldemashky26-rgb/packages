import 'dart:math';

import '../models/models.index.dart';

/// Utility class for location calculations
class LocationUtils {
  LocationUtils._();

  /// Earth's radius in meters
  static const double earthRadiusMeters = 6371000.0;

  /// Validate latitude (must be between -90 and 90)
  static bool isValidLatitude(double latitude) {
    return latitude >= -90.0 && latitude <= 90.0;
  }

  /// Validate longitude (must be between -180 and 180)
  static bool isValidLongitude(double longitude) {
    return longitude >= -180.0 && longitude <= 180.0;
  }

  /// Validate a LocationData object
  static bool isValidLocation(LocationData location) {
    return isValidLatitude(location.latitude) &&
        isValidLongitude(location.longitude);
  }

  /// Calculate distance between two locations in meters
  /// Uses Haversine formula
  static double calculateDistance(LocationData start, LocationData end) {
    final lat1 = _degreesToRadians(start.latitude);
    final lat2 = _degreesToRadians(end.latitude);
    final deltaLat = _degreesToRadians(end.latitude - start.latitude);
    final deltaLng = _degreesToRadians(end.longitude - start.longitude);

    final a = sin(deltaLat / 2) * sin(deltaLat / 2) +
        cos(lat1) * cos(lat2) * sin(deltaLng / 2) * sin(deltaLng / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadiusMeters * c;
  }

  /// Calculate bearing between two locations in degrees (0-360)
  /// 0 = North, 90 = East, 180 = South, 270 = West
  static double calculateBearing(LocationData start, LocationData end) {
    final lat1 = _degreesToRadians(start.latitude);
    final lat2 = _degreesToRadians(end.latitude);
    final deltaLng = _degreesToRadians(end.longitude - start.longitude);

    final y = sin(deltaLng) * cos(lat2);
    final x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(deltaLng);

    final bearing = atan2(y, x);
    return (_radiansToDegrees(bearing) + 360) % 360;
  }

  /// Calculate speed in meters per second
  /// Returns null if time difference is too small (<100ms)
  static double? calculateSpeed(LocationData start, LocationData end) {
    final timeDiff = end.timestamp.difference(start.timestamp).inMilliseconds;

    if (timeDiff < 100) return null;

    final distance = calculateDistance(start, end);
    final timeInSeconds = timeDiff / 1000.0;

    return distance / timeInSeconds;
  }

  /// Calculate average speed from a list of locations
  /// Returns null if insufficient data
  static double? calculateAverageSpeed(List<LocationData> locations) {
    if (locations.length < 2) return null;

    double totalDistance = 0;
    for (int i = 1; i < locations.length; i++) {
      totalDistance += calculateDistance(locations[i - 1], locations[i]);
    }

    final totalTime = locations.last.timestamp
        .difference(locations.first.timestamp)
        .inMilliseconds;

    if (totalTime < 100) return null;

    return totalDistance / (totalTime / 1000.0);
  }

  /// Calculate total distance traveled from a list of locations
  static double calculateTotalDistance(List<LocationData> locations) {
    if (locations.length < 2) return 0;

    double totalDistance = 0;
    for (int i = 1; i < locations.length; i++) {
      totalDistance += calculateDistance(locations[i - 1], locations[i]);
    }

    return totalDistance;
  }

  /// Move a location by distance and bearing
  /// Returns a new LocationData at the calculated position
  static LocationData moveLocation(
    LocationData start,
    double distanceInMeters,
    double bearingInDegrees,
  ) {
    final lat1 = _degreesToRadians(start.latitude);
    final lng1 = _degreesToRadians(start.longitude);
    final bearing = _degreesToRadians(bearingInDegrees);
    final angularDistance = distanceInMeters / earthRadiusMeters;

    final lat2 = asin(
      sin(lat1) * cos(angularDistance) +
          cos(lat1) * sin(angularDistance) * cos(bearing),
    );

    final lng2 = lng1 +
        atan2(
          sin(bearing) * sin(angularDistance) * cos(lat1),
          cos(angularDistance) - sin(lat1) * sin(lat2),
        );

    return LocationData(
      latitude: _radiansToDegrees(lat2),
      longitude: _radiansToDegrees(lng2),
      accuracy: start.accuracy,
      timestamp: DateTime.now(),
    );
  }

  /// Calculate midpoint between two locations
  static LocationData calculateMidpoint(LocationData start, LocationData end) {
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

    return LocationData(
      latitude: _radiansToDegrees(lat3),
      longitude: _radiansToDegrees(lng3),
      accuracy: (start.accuracy + end.accuracy) / 2,
      timestamp: DateTime.now(),
    );
  }

  /// Check if a location is within a circular area
  static bool isLocationInRadius(
    LocationData location,
    LocationData center,
    double radiusMeters,
  ) {
    final distance = calculateDistance(location, center);
    return distance <= radiusMeters;
  }

  /// Convert speed from m/s to km/h
  static double metersPerSecondToKmh(double metersPerSecond) {
    return metersPerSecond * 3.6;
  }

  /// Convert speed from m/s to mph
  static double metersPerSecondToMph(double metersPerSecond) {
    return metersPerSecond * 2.23694;
  }

  /// Convert distance from meters to kilometers
  static double metersToKilometers(double meters) {
    return meters / 1000.0;
  }

  /// Convert distance from meters to miles
  static double metersToMiles(double meters) {
    return meters / 1609.34;
  }

  /// Get bearing as compass direction (N, NE, E, SE, S, SW, W, NW)
  static String bearingToCompassDirection(double bearing) {
    const directions = ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'];
    final index = ((bearing + 22.5) / 45.0).floor() % 8;
    return directions[index];
  }

  /// Format distance in human-readable format
  static String formatDistance(double meters) {
    if (meters < 1000) {
      return '${meters.toStringAsFixed(0)}m';
    } else {
      return '${(meters / 1000).toStringAsFixed(1)}km';
    }
  }

  /// Format speed in human-readable format (km/h)
  static String formatSpeed(double metersPerSecond) {
    final kmh = metersPerSecondToKmh(metersPerSecond);
    return '${kmh.toStringAsFixed(1)} km/h';
  }

  static double _degreesToRadians(double degrees) => degrees * pi / 180;
  static double _radiansToDegrees(double radians) => radians * 180 / pi;
}
