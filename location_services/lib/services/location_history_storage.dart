import '../models/models.index.dart';

/// Interface for storing and retrieving location history
abstract class LocationHistoryStorage {
  /// Save a location to history
  Future<void> addLocation(LocationData location);

  /// Get all stored locations
  /// Returns locations sorted by timestamp (newest first)
  Future<List<LocationData>> getAllLocations();

  /// Get locations within a time range
  /// Returns locations sorted by timestamp (newest first)
  Future<List<LocationData>> getLocationsByTimeRange(
    DateTime start,
    DateTime end,
  );

  /// Get the last N locations
  /// Returns locations sorted by timestamp (newest first)
  Future<List<LocationData>> getLastNLocations(int count);

  /// Clear all location history
  Future<void> clearHistory();

  /// Clear locations older than a specific date
  Future<void> clearLocationsBefore(DateTime date);

  /// Get total count of stored locations
  Future<int> getLocationCount();

  /// Set maximum number of locations to store
  /// When exceeded, oldest locations are automatically removed
  Future<void> setMaxLocationCount(int maxCount);

  /// Get current maximum location count
  Future<int> getMaxLocationCount();
}
