/// Base exception for location services
class LocationException implements Exception {
  final String message;
  final dynamic error;
  final StackTrace? stackTrace;

  const LocationException({required this.message, this.error, this.stackTrace});

  @override
  String toString() => 'LocationException: $message';
}

/// Exception thrown when location permission is denied
class PermissionDeniedException extends LocationException {
  PermissionDeniedException({String? message, super.error, super.stackTrace})
    : super(message: message ?? 'Location permission denied by user');
}

/// Exception thrown when location permission is permanently denied
class PermissionDeniedForeverException extends LocationException {
  PermissionDeniedForeverException({
    String? message,
    super.error,
    super.stackTrace,
  }) : super(
         message:
             message ??
             'Location permission permanently denied. Please enable in settings.',
       );
}

/// Exception thrown when location services are disabled
class LocationServicesDisabledException extends LocationException {
  LocationServicesDisabledException({
    String? message,
    super.error,
    super.stackTrace,
  }) : super(
         message:
             message ??
             'Location services are disabled. Please enable in device settings.',
       );
}

/// Exception thrown when location request times out
class LocationTimeoutException extends LocationException {
  LocationTimeoutException({String? message, super.error, super.stackTrace})
    : super(message: message ?? 'Location request timed out');
}

/// Exception thrown when location tracking fails
class LocationTrackingException extends LocationException {
  LocationTrackingException({String? message, super.error, super.stackTrace})
    : super(message: message ?? 'Failed to track location');
}

/// Exception thrown for geofence-related errors
class GeofenceException extends LocationException {
  GeofenceException({String? message, super.error, super.stackTrace})
    : super(message: message ?? 'Geofence operation failed');
}

/// Exception thrown when location history operation fails
class LocationHistoryException extends LocationException {
  LocationHistoryException({String? message, super.error, super.stackTrace})
    : super(message: message ?? 'Location history operation failed');
}

/// Exception thrown for invalid location data
class InvalidLocationException extends LocationException {
  InvalidLocationException({String? message, super.error, super.stackTrace})
    : super(message: message ?? 'Invalid location data');
}
