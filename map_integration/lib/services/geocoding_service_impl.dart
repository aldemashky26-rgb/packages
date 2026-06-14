import 'package:geocoding/geocoding.dart';
import '../exceptions/exceptions.index.dart';
import '../models/models.index.dart';
import 'geocoding_service.dart';

/// Geocoding service implementation using geocoding package
class GeocodingServiceImpl implements GeocodingService {
  @override
  Future<MapCoordinate?> geocodeAddress(String address) async {
    try {
      final locations = await locationFromAddress(address);
      if (locations.isEmpty) return null;

      final location = locations.first;
      return MapCoordinate(
        latitude: location.latitude,
        longitude: location.longitude,
      );
    } catch (e) {
      throw GeocodingException(
        message: 'Failed to geocode address: $address',
        error: e,
      );
    }
  }

  @override
  Future<MapAddress?> reverseGeocode(MapCoordinate coordinate) async {
    try {
      final placemarks = await placemarkFromCoordinates(
        coordinate.latitude,
        coordinate.longitude,
      );

      if (placemarks.isEmpty) return null;

      final placemark = placemarks.first;
      return MapAddress(
        street: placemark.street,
        city: placemark.locality,
        state: placemark.administrativeArea,
        country: placemark.country,
        postalCode: placemark.postalCode,
        formattedAddress: _formatAddress(placemark),
      );
    } catch (e) {
      throw ReverseGeocodingException(
        message: 'Failed to reverse geocode coordinates',
        error: e,
      );
    }
  }

  @override
  Future<List<MapAddress>> searchPlaces(String query) async {
    try {
      final locations = await locationFromAddress(query);

      final addresses = <MapAddress>[];
      for (final location in locations) {
        final placemarks = await placemarkFromCoordinates(
          location.latitude,
          location.longitude,
        );

        if (placemarks.isNotEmpty) {
          final placemark = placemarks.first;
          addresses.add(
            MapAddress(
              street: placemark.street,
              city: placemark.locality,
              state: placemark.administrativeArea,
              country: placemark.country,
              postalCode: placemark.postalCode,
              formattedAddress: _formatAddress(placemark),
            ),
          );
        }
      }

      return addresses;
    } catch (e) {
      throw GeocodingException(
        message: 'Failed to search places: $query',
        error: e,
      );
    }
  }

  String _formatAddress(Placemark placemark) {
    final parts = <String>[
      if (placemark.street?.isNotEmpty == true) placemark.street!,
      if (placemark.locality?.isNotEmpty == true) placemark.locality!,
      if (placemark.administrativeArea?.isNotEmpty == true)
        placemark.administrativeArea!,
      if (placemark.postalCode?.isNotEmpty == true) placemark.postalCode!,
      if (placemark.country?.isNotEmpty == true) placemark.country!,
    ];

    return parts.join(', ');
  }
}
