import '../models/models.index.dart';

/// Interface for managing geofences
abstract class GeofenceManager {
  /// Add a geofence for monitoring
  /// Throws [GeofenceException] if operation fails
  Future<void> addGeofence(Geofence geofence);

  /// Remove a geofence by ID
  Future<void> removeGeofence(String geofenceId);

  /// Remove all geofences
  Future<void> removeAllGeofences();

  /// Get all active geofences
  Future<List<Geofence>> getActiveGeofences();

  /// Get a specific geofence by ID
  Future<Geofence?> getGeofence(String geofenceId);

  /// Stream of geofence events (enter, exit, dwell)
  /// Emits events when user crosses geofence boundaries
  Stream<GeofenceEvent> get geofenceEventStream;

  /// Check if a location is inside a geofence
  bool isLocationInGeofence(
    LocationData location,
    Geofence geofence,
  );

  /// Get distance from location to geofence center
  double getDistanceToGeofenceCenter(
    LocationData location,
    Geofence geofence,
  );

  /// Start monitoring geofences
  /// Must be called after adding geofences
  Future<void> startMonitoring();

  /// Stop monitoring geofences
  Future<void> stopMonitoring();

  /// Whether geofence monitoring is active
  bool get isMonitoring;

  /// Dispose resources
  void dispose();
}
