import 'package:flutter_test/flutter_test.dart';
import 'package:map_integration/map_integration.dart';

void main() {
  group('MapCoordinate', () {
    test('should create coordinate with latitude and longitude', () {
      const coordinate = MapCoordinate(latitude: 37.7749, longitude: -122.4194);

      expect(coordinate.latitude, 37.7749);
      expect(coordinate.longitude, -122.4194);
    });

    test('should be equal when coordinates are the same', () {
      const coord1 = MapCoordinate(latitude: 37.7749, longitude: -122.4194);
      const coord2 = MapCoordinate(latitude: 37.7749, longitude: -122.4194);

      expect(coord1, equals(coord2));
    });

    test('should not be equal when coordinates differ', () {
      const coord1 = MapCoordinate(latitude: 37.7749, longitude: -122.4194);
      const coord2 = MapCoordinate(latitude: 34.0522, longitude: -118.2437);

      expect(coord1, isNot(equals(coord2)));
    });

    test('should convert to JSON', () {
      const coordinate = MapCoordinate(latitude: 37.7749, longitude: -122.4194);
      final json = coordinate.toJson();

      expect(json['latitude'], 37.7749);
      expect(json['longitude'], -122.4194);
    });

    test('should create from JSON', () {
      final json = {'latitude': 37.7749, 'longitude': -122.4194};
      final coordinate = MapCoordinate.fromJson(json);

      expect(coordinate.latitude, 37.7749);
      expect(coordinate.longitude, -122.4194);
    });
  });

  group('MapBounds', () {
    test('should calculate center correctly', () {
      const bounds = MapBounds(
        southwest: MapCoordinate(latitude: 37.0, longitude: -122.0),
        northeast: MapCoordinate(latitude: 38.0, longitude: -121.0),
      );

      final center = bounds.center;
      expect(center.latitude, 37.5);
      expect(center.longitude, -121.5);
    });

    test('should check if coordinate is within bounds', () {
      const bounds = MapBounds(
        southwest: MapCoordinate(latitude: 37.0, longitude: -122.0),
        northeast: MapCoordinate(latitude: 38.0, longitude: -121.0),
      );

      const inside = MapCoordinate(latitude: 37.5, longitude: -121.5);
      const outside = MapCoordinate(latitude: 36.0, longitude: -123.0);

      expect(bounds.contains(inside), isTrue);
      expect(bounds.contains(outside), isFalse);
    });
  });
}
