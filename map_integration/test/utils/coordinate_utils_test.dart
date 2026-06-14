import 'package:flutter_test/flutter_test.dart';
import 'package:map_integration/map_integration.dart';

void main() {
  group('CoordinateUtils', () {
    test('should calculate distance between two coordinates', () {
      // San Francisco to Los Angeles
      const sf = MapCoordinate(latitude: 37.7749, longitude: -122.4194);
      const la = MapCoordinate(latitude: 34.0522, longitude: -118.2437);

      final distance = CoordinateUtils.calculateDistance(sf, la);

      // Expected distance is approximately 559 km (559000 meters)
      expect(distance, greaterThan(550000));
      expect(distance, lessThan(570000));
    });

    test('should calculate bearing between two coordinates', () {
      const start = MapCoordinate(latitude: 0, longitude: 0);
      const north = MapCoordinate(latitude: 1, longitude: 0);
      const east = MapCoordinate(latitude: 0, longitude: 1);

      final bearingNorth = CoordinateUtils.calculateBearing(start, north);
      final bearingEast = CoordinateUtils.calculateBearing(start, east);

      expect(bearingNorth, closeTo(0, 1)); // North is 0°
      expect(bearingEast, closeTo(90, 1)); // East is 90°
    });

    test('should calculate midpoint between two coordinates', () {
      const coord1 = MapCoordinate(latitude: 0, longitude: 0);
      const coord2 = MapCoordinate(latitude: 10, longitude: 10);

      final midpoint = CoordinateUtils.calculateMidpoint(coord1, coord2);

      expect(midpoint.latitude, closeTo(5, 0.5));
      expect(midpoint.longitude, closeTo(5, 0.5));
    });

    test('should calculate bounds for list of coordinates', () {
      final coordinates = [
        const MapCoordinate(latitude: 37.7749, longitude: -122.4194),
        const MapCoordinate(latitude: 34.0522, longitude: -118.2437),
        const MapCoordinate(latitude: 40.7128, longitude: -74.0060),
      ];

      final bounds = CoordinateUtils.calculateBounds(coordinates);

      expect(bounds.southwest.latitude, closeTo(34.0522, 0.0001));
      expect(bounds.southwest.longitude, closeTo(-122.4194, 0.0001));
      expect(bounds.northeast.latitude, closeTo(40.7128, 0.0001));
      expect(bounds.northeast.longitude, closeTo(-74.0060, 0.0001));
    });

    test('should throw error for empty coordinates list', () {
      expect(
        () => CoordinateUtils.calculateBounds([]),
        throwsArgumentError,
      );
    });

    test('should move coordinate by distance and bearing', () {
      const start = MapCoordinate(latitude: 0, longitude: 0);
      const distanceMeters = 111320.0; // Approximately 1 degree at equator
      const bearingNorth = 0.0;

      final moved = CoordinateUtils.moveCoordinate(
        start,
        distanceMeters,
        bearingNorth,
      );

      expect(moved.latitude, closeTo(1.0, 0.1));
      expect(moved.longitude, closeTo(0.0, 0.1));
    });
  });
}
