import 'package:flutter_test/flutter_test.dart';
import 'package:map_integration/map_integration.dart';

void main() {
  group('MapException', () {
    test('should create exception with message', () {
      final exception = MapException(message: 'Test error');

      expect(exception.message, 'Test error');
      expect(exception.error, isNull);
    });

    test('toString should return formatted string', () {
      final exception = MapException(message: 'Test error');

      expect(exception.toString(), 'MapException: Test error');
    });

    test('should implement Exception', () {
      final exception = MapException(message: 'Test error');
      expect(exception, isA<Exception>());
    });
  });

  group('GeocodingException', () {
    test('should have default message', () {
      final exception = GeocodingException();

      expect(exception.message, 'Failed to geocode location');
    });

    test('should accept custom message', () {
      final exception = GeocodingException(message: 'Custom error');

      expect(exception.message, 'Custom error');
    });
  });

  group('ReverseGeocodingException', () {
    test('should have default message', () {
      final exception = ReverseGeocodingException();

      expect(exception.message, 'Failed to reverse geocode coordinates');
    });
  });

  group('MapInitializationException', () {
    test('should have default message', () {
      final exception = MapInitializationException();

      expect(exception.message, 'Failed to initialize map');
    });
  });
}
