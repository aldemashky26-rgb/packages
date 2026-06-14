import '../models/models.index.dart';

/// Interface for location tracking services
abstract class LocationService {
  /// Check if location services are enabled on the device
  Future<bool> isLocationServiceEnabled();

  /// Get the current location once
  /// Throws [LocationServicesDisabledException] if services are disabled
  /// Throws [PermissionDeniedException] if permission is not granted
  /// Throws [LocationTimeoutException] if timeout occurs
  Future<LocationData> getCurrentLocation({
    LocationSettings? settings,
  });

  /// Get the last known location (cached)
  /// Returns null if no cached location is available
  Future<LocationData?> getLastKnownLocation();

  /// Stream of location updates
  /// Continuously emits new locations based on the provided settings
  /// Throws exceptions on stream if errors occur
  Stream<LocationData> getLocationStream({
    LocationSettings? settings,
  });

  /// Calculate distance between two locations in meters
  /// Uses Haversine formula
  double calculateDistance(
    LocationData start,
    LocationData end,
  );

  /// Calculate bearing between two locations in degrees (0-360)
  /// 0 = North, 90 = East, 180 = South, 270 = West
  double calculateBearing(
    LocationData start,
    LocationData end,
  );

  /// Calculate speed in meters per second based on two locations
  /// Returns null if time difference is too small or locations are invalid
  double? calculateSpeed(
    LocationData start,
    LocationData end,
  );

  /// Open device location settings
  Future<bool> openLocationSettings();

  /// Open app-specific settings
  Future<bool> openAppSettings();

  /// Dispose resources
  void dispose();
}
