import '../models/models.index.dart';

/// Interface for map controller operations
abstract class MapController {
  /// Move camera to a specific position
  Future<void> animateCamera(MapCameraPosition position);

  /// Move camera to show all markers
  Future<void> fitBounds(MapBounds bounds, {double padding = 50});

  /// Get current camera position
  Future<MapCameraPosition> getCameraPosition();

  /// Get current visible region
  Future<MapBounds> getVisibleRegion();

  /// Add a marker to the map
  Future<void> addMarker(MapMarkerData marker);

  /// Remove a marker from the map
  Future<void> removeMarker(String markerId);

  /// Update marker position
  Future<void> updateMarker(MapMarkerData marker);

  /// Clear all markers
  Future<void> clearMarkers();

  /// Add a polyline to the map
  Future<void> addPolyline(MapPolylineData polyline);

  /// Remove a polyline from the map
  Future<void> removePolyline(String polylineId);

  /// Clear all polylines
  Future<void> clearPolylines();


  /// Set map style (JSON string)
  Future<void> setMapStyle(String? style);


  /// Dispose controller resources
  void dispose();
}
