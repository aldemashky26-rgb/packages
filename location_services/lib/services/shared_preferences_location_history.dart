import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../exceptions/exceptions.index.dart';
import '../models/models.index.dart';
import 'location_history_storage.dart';

/// Implementation of [LocationHistoryStorage] using SharedPreferences
class SharedPreferencesLocationHistory implements LocationHistoryStorage {
  final SharedPreferences _prefs;
  static const String _locationsKey = 'location_history_locations';
  static const String _maxCountKey = 'location_history_max_count';
  static const int _defaultMaxCount = 1000;

  SharedPreferencesLocationHistory(this._prefs);

  @override
  Future<void> addLocation(LocationData location) async {
    try {
      final locations = await getAllLocations();
      locations.insert(0, location); // Add to beginning (newest first)

      // Enforce max count
      final maxCount = await getMaxLocationCount();
      if (locations.length > maxCount) {
        locations.removeRange(maxCount, locations.length);
      }

      await _saveLocations(locations);
    } catch (e) {
      throw LocationHistoryException(
        message: 'Failed to add location to history',
        error: e,
      );
    }
  }

  @override
  Future<List<LocationData>> getAllLocations() async {
    try {
      final jsonString = _prefs.getString(_locationsKey);
      if (jsonString == null || jsonString.isEmpty) {
        return [];
      }

      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList
          .map((json) => LocationData.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw LocationHistoryException(
        message: 'Failed to retrieve location history',
        error: e,
      );
    }
  }

  @override
  Future<List<LocationData>> getLocationsByTimeRange(
    DateTime start,
    DateTime end,
  ) async {
    try {
      final allLocations = await getAllLocations();
      return allLocations
          .where((loc) =>
              loc.timestamp.isAfter(start) && loc.timestamp.isBefore(end))
          .toList();
    } catch (e) {
      throw LocationHistoryException(
        message: 'Failed to retrieve locations by time range',
        error: e,
      );
    }
  }

  @override
  Future<List<LocationData>> getLastNLocations(int count) async {
    try {
      final allLocations = await getAllLocations();
      if (allLocations.length <= count) {
        return allLocations;
      }
      return allLocations.sublist(0, count);
    } catch (e) {
      throw LocationHistoryException(
        message: 'Failed to retrieve last N locations',
        error: e,
      );
    }
  }

  @override
  Future<void> clearHistory() async {
    try {
      await _prefs.remove(_locationsKey);
    } catch (e) {
      throw LocationHistoryException(
        message: 'Failed to clear location history',
        error: e,
      );
    }
  }

  @override
  Future<void> clearLocationsBefore(DateTime date) async {
    try {
      final allLocations = await getAllLocations();
      final filteredLocations =
          allLocations.where((loc) => loc.timestamp.isAfter(date)).toList();
      await _saveLocations(filteredLocations);
    } catch (e) {
      throw LocationHistoryException(
        message: 'Failed to clear locations before date',
        error: e,
      );
    }
  }

  @override
  Future<int> getLocationCount() async {
    try {
      final locations = await getAllLocations();
      return locations.length;
    } catch (e) {
      throw LocationHistoryException(
        message: 'Failed to get location count',
        error: e,
      );
    }
  }

  @override
  Future<void> setMaxLocationCount(int maxCount) async {
    try {
      if (maxCount <= 0) {
        throw LocationHistoryException(
          message: 'Max count must be greater than 0',
        );
      }

      await _prefs.setInt(_maxCountKey, maxCount);

      // Enforce new limit
      final locations = await getAllLocations();
      if (locations.length > maxCount) {
        final trimmedLocations = locations.sublist(0, maxCount);
        await _saveLocations(trimmedLocations);
      }
    } catch (e) {
      throw LocationHistoryException(
        message: 'Failed to set max location count',
        error: e,
      );
    }
  }

  @override
  Future<int> getMaxLocationCount() async {
    return _prefs.getInt(_maxCountKey) ?? _defaultMaxCount;
  }

  Future<void> _saveLocations(List<LocationData> locations) async {
    final jsonList = locations.map((loc) => loc.toJson()).toList();
    final jsonString = json.encode(jsonList);
    await _prefs.setString(_locationsKey, jsonString);
  }
}
