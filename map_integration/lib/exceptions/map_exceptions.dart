/// Base exception for map-related errors
class MapException implements Exception {
  final String message;
  final dynamic error;

  MapException({required this.message, this.error});

  @override
  String toString() => 'MapException: $message';
}

/// Exception thrown when geocoding fails
class GeocodingException extends MapException {
  GeocodingException({String? message, super.error})
      : super(message: message ?? 'Failed to geocode location');
}

/// Exception thrown when reverse geocoding fails
class ReverseGeocodingException extends MapException {
  ReverseGeocodingException({String? message, super.error})
      : super(message: message ?? 'Failed to reverse geocode coordinates');
}

/// Exception thrown when map initialization fails
class MapInitializationException extends MapException {
  MapInitializationException({String? message, super.error})
      : super(message: message ?? 'Failed to initialize map');
}

/// Exception thrown when location picker encounters an error
class LocationPickerException extends MapException {
  LocationPickerException({String? message, super.error})
      : super(message: message ?? 'Location picker error');
}

/// Exception thrown when marker operations fail
class MarkerException extends MapException {
  MarkerException({String? message, super.error})
      : super(message: message ?? 'Marker operation failed');
}

/// Exception thrown when polyline operations fail
class PolylineException extends MapException {
  PolylineException({String? message, super.error})
      : super(message: message ?? 'Polyline operation failed');
}
