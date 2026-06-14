import 'package:flutter_test/flutter_test.dart';
import 'package:map_integration/map_integration.dart';

void main() {
  group('RouteUtils', () {
    test('should calculate route distance', () {
      final points = [
        const MapCoordinate(latitude: 0, longitude: 0),
        const MapCoordinate(latitude: 1, longitude: 0),
        const MapCoordinate(latitude: 1, longitude: 1),
      ];

      final distance = RouteUtils.calculateRouteDistance(points);

      // Should be approximately 2 degrees worth of distance
      expect(distance, greaterThan(200000)); // > 200 km
      expect(distance, lessThan(250000)); // < 250 km
    });

    test('should return 0 for empty route', () {
      expect(RouteUtils.calculateRouteDistance([]), 0);
    });

    test('should return 0 for single point route', () {
      final distance = RouteUtils.calculateRouteDistance([
        const MapCoordinate(latitude: 0, longitude: 0),
      ]);
      expect(distance, 0);
    });

    test('should estimate travel time correctly', () {
      // 40 km at 40 km/h = 1 hour = 3600 seconds
      final time = RouteUtils.estimateTravelTime(40000, speedKmh: 40);
      expect(time, closeTo(3600, 10));
    });

    test('should format distance in meters', () {
      expect(RouteUtils.formatDistance(500), '500 m');
      expect(RouteUtils.formatDistance(0), '0 m');
    });

    test('should format distance in kilometers', () {
      expect(RouteUtils.formatDistance(1500), '1.5 km');
      expect(RouteUtils.formatDistance(10000), '10.0 km');
    });

    test('should format duration in seconds', () {
      expect(RouteUtils.formatDuration(30), '30 sec');
    });

    test('should format duration in minutes', () {
      expect(RouteUtils.formatDuration(90), '1 min');
      expect(RouteUtils.formatDuration(600), '10 min');
    });

    test('should format duration in hours and minutes', () {
      expect(RouteUtils.formatDuration(3600), '1 hr');
      expect(RouteUtils.formatDuration(5400), '1 hr 30 min');
    });

    test('should decode polyline correctly', () {
      // Encoded polyline for a simple path
      const encoded = '_p~iF~ps|U_ulLnnqC_mqNvxq`@';
      final points = RouteUtils.decodePolyline(encoded);

      expect(points.length, 3);
      expect(points[0].latitude, closeTo(38.5, 0.1));
      expect(points[0].longitude, closeTo(-120.2, 0.1));
    });

    test('should encode polyline correctly', () {
      final points = [
        const MapCoordinate(latitude: 38.5, longitude: -120.2),
        const MapCoordinate(latitude: 40.7, longitude: -120.95),
        const MapCoordinate(latitude: 43.252, longitude: -126.453),
      ];

      final encoded = RouteUtils.encodePolyline(points);
      final decoded = RouteUtils.decodePolyline(encoded);

      expect(decoded.length, points.length);
      for (int i = 0; i < points.length; i++) {
        expect(decoded[i].latitude, closeTo(points[i].latitude, 0.00001));
        expect(decoded[i].longitude, closeTo(points[i].longitude, 0.00001));
      }
    });

    test('should simplify route', () {
      // Create a route with many points in a straight line
      final points = List.generate(
        100,
        (i) => MapCoordinate(
          latitude: 0 + i * 0.01,
          longitude: 0 + i * 0.01,
        ),
      );

      final simplified = RouteUtils.simplifyRoute(points, tolerance: 100);

      // A straight line should simplify to just 2 points
      expect(simplified.length, 2);
      expect(simplified.first, points.first);
      expect(simplified.last, points.last);
    });
  });
}
