import '../models/models.index.dart';

/// Interface for geocoding operations
abstract class GeocodingService {
  /// Convert address to coordinates
  Future<MapCoordinate?> geocodeAddress(String address);

  /// Convert coordinates to address
  Future<MapAddress?> reverseGeocode(MapCoordinate coordinate);

  /// Search for places
  Future<List<MapAddress>> searchPlaces(String query);
}
