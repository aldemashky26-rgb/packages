import '../models/models.index.dart';
import 'coordinate_utils.dart';

/// Utility class for route-related calculations
class RouteUtils {
  RouteUtils._();

  /// Calculate total distance of a route in meters
  static double calculateRouteDistance(List<MapCoordinate> points) {
    if (points.length < 2) return 0;

    double totalDistance = 0;
    for (int i = 0; i < points.length - 1; i++) {
      totalDistance += CoordinateUtils.calculateDistance(
        points[i],
        points[i + 1],
      );
    }
    return totalDistance;
  }

  /// Estimate travel time in seconds based on distance and speed
  ///
  /// [distanceInMeters] - Total distance
  /// [speedKmh] - Average speed in km/h (default 40 km/h for city driving)
  static int estimateTravelTime(
    double distanceInMeters, {
    double speedKmh = 40.0,
  }) {
    if (distanceInMeters <= 0 || speedKmh <= 0) return 0;
    final speedMps = speedKmh * 1000 / 3600; // Convert to meters per second
    return (distanceInMeters / speedMps).round();
  }

  /// Format distance for display
  ///
  /// Returns formatted string like "1.5 km" or "500 m"
  static String formatDistance(double meters) {
    if (meters >= 1000) {
      return '${(meters / 1000).toStringAsFixed(1)} km';
    }
    return '${meters.round()} m';
  }

  /// Format duration for display
  ///
  /// Returns formatted string like "15 min" or "1 hr 30 min"
  static String formatDuration(int seconds) {
    if (seconds < 60) return '$seconds sec';

    final minutes = seconds ~/ 60;
    if (minutes < 60) return '$minutes min';

    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;
    if (remainingMinutes == 0) return '$hours hr';
    return '$hours hr $remainingMinutes min';
  }

  /// Decode a Google Maps encoded polyline string
  ///
  /// Returns list of coordinates decoded from the polyline
  static List<MapCoordinate> decodePolyline(String encoded) {
    final points = <MapCoordinate>[];
    int index = 0;
    int lat = 0;
    int lng = 0;

    while (index < encoded.length) {
      // Decode latitude
      int shift = 0;
      int result = 0;
      int b;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      lat += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);

      // Decode longitude
      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      lng += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);

      points.add(MapCoordinate(
        latitude: lat / 1e5,
        longitude: lng / 1e5,
      ));
    }

    return points;
  }

  /// Encode a list of coordinates to Google Maps polyline format
  static String encodePolyline(List<MapCoordinate> points) {
    final buffer = StringBuffer();
    int prevLat = 0;
    int prevLng = 0;

    for (final point in points) {
      final lat = (point.latitude * 1e5).round();
      final lng = (point.longitude * 1e5).round();

      buffer.write(_encodeValue(lat - prevLat));
      buffer.write(_encodeValue(lng - prevLng));

      prevLat = lat;
      prevLng = lng;
    }

    return buffer.toString();
  }

  static String _encodeValue(int value) {
    value = value < 0 ? ~(value << 1) : value << 1;
    final buffer = StringBuffer();
    while (value >= 0x20) {
      buffer.writeCharCode((0x20 | (value & 0x1F)) + 63);
      value >>= 5;
    }
    buffer.writeCharCode(value + 63);
    return buffer.toString();
  }

  /// Simplify a route by reducing the number of points
  ///
  /// Uses Ramer-Douglas-Peucker algorithm
  /// [tolerance] is in meters
  static List<MapCoordinate> simplifyRoute(
    List<MapCoordinate> points, {
    double tolerance = 10.0,
  }) {
    if (points.length <= 2) return points;

    // Find point with maximum distance
    double maxDistance = 0;
    int maxIndex = 0;

    final start = points.first;
    final end = points.last;

    for (int i = 1; i < points.length - 1; i++) {
      final distance = _perpendicularDistance(points[i], start, end);
      if (distance > maxDistance) {
        maxDistance = distance;
        maxIndex = i;
      }
    }

    // If max distance is greater than tolerance, recursively simplify
    if (maxDistance > tolerance) {
      final firstHalf = simplifyRoute(
        points.sublist(0, maxIndex + 1),
        tolerance: tolerance,
      );
      final secondHalf = simplifyRoute(
        points.sublist(maxIndex),
        tolerance: tolerance,
      );

      return [...firstHalf.sublist(0, firstHalf.length - 1), ...secondHalf];
    }

    return [start, end];
  }

  /// Calculates the perpendicular (shortest) distance from [point] to the line segment
  /// defined by [lineStart] and [lineEnd], using Haversine distance.
  ///
  /// Returns the distance in meters.
  static double _perpendicularDistance(
    MapCoordinate point,
    MapCoordinate lineStart,
    MapCoordinate lineEnd,
  ) {
    // Calculate differences in longitude and latitude
    final dx = lineEnd.longitude - lineStart.longitude;
    final dy = lineEnd.latitude - lineStart.latitude;

    // If start and end are the same point, just return distance to start
    if (dx == 0 && dy == 0) {
      return CoordinateUtils.calculateDistance(point, lineStart);
    }

    // Project point onto the segment, parameterized from lineStart (t in [0,1])
    final t = ((point.longitude - lineStart.longitude) * dx +
            (point.latitude - lineStart.latitude) * dy) /
        (dx * dx + dy * dy);

    // Get projected nearest coordinate (may be outside the segment)
    final nearestLng = lineStart.longitude + t * dx;
    final nearestLat = lineStart.latitude + t * dy;

    // Compute Haversine distance from the point to the nearest coordinate
    return CoordinateUtils.calculateDistance(
      point,
      MapCoordinate(latitude: nearestLat, longitude: nearestLng),
    );
  }
}
