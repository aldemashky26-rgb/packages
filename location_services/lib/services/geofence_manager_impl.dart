import 'dart:async';

import '../exceptions/exceptions.index.dart';
import '../models/models.index.dart';
import 'geofence_manager.dart';
import 'location_service.dart';

/// Implementation of [GeofenceManager]
/// Monitors geofences by tracking location changes
class GeofenceManagerImpl implements GeofenceManager {
  final LocationService _locationService;
  final Map<String, Geofence> _geofences = {};
  final Map<String, bool> _insideGeofence = {};
  final Map<String, DateTime?> _enteredAt = {};

  StreamController<GeofenceEvent>? _eventController;
  StreamSubscription<LocationData>? _locationSubscription;
  bool _isMonitoring = false;

  GeofenceManagerImpl(this._locationService);

  @override
  Future<void> addGeofence(Geofence geofence) async {
    try {
      if (geofence.radius <= 0) {
        throw GeofenceException(
          message: 'Geofence radius must be greater than 0',
        );
      }

      if (geofence.isExpired) {
        throw GeofenceException(
          message: 'Cannot add expired geofence',
        );
      }

      _geofences[geofence.id] = geofence;
      _insideGeofence[geofence.id] = false;
      _enteredAt[geofence.id] = null;
    } catch (e) {
      throw GeofenceException(
        message: 'Failed to add geofence',
        error: e,
      );
    }
  }

  @override
  Future<void> removeGeofence(String geofenceId) async {
    _geofences.remove(geofenceId);
    _insideGeofence.remove(geofenceId);
    _enteredAt.remove(geofenceId);
  }

  @override
  Future<void> removeAllGeofences() async {
    _geofences.clear();
    _insideGeofence.clear();
    _enteredAt.clear();
  }

  @override
  Future<List<Geofence>> getActiveGeofences() async {
    // Remove expired geofences
    final expiredIds = _geofences.values
        .where((g) => g.isExpired)
        .map((g) => g.id)
        .toList();

    for (final id in expiredIds) {
      await removeGeofence(id);
    }

    return _geofences.values.toList();
  }

  @override
  Future<Geofence?> getGeofence(String geofenceId) async {
    return _geofences[geofenceId];
  }

  @override
  Stream<GeofenceEvent> get geofenceEventStream {
    _eventController ??= StreamController<GeofenceEvent>.broadcast();
    return _eventController!.stream;
  }

  @override
  bool isLocationInGeofence(LocationData location, Geofence geofence) {
    final distance = getDistanceToGeofenceCenter(location, geofence);
    return distance <= geofence.radius;
  }

  @override
  double getDistanceToGeofenceCenter(
    LocationData location,
    Geofence geofence,
  ) {
    return _locationService.calculateDistance(
      LocationData(
        latitude: geofence.latitude,
        longitude: geofence.longitude,
        accuracy: 0,
        timestamp: DateTime.now(),
      ),
      location,
    );
  }

  @override
  Future<void> startMonitoring() async {
    if (_isMonitoring) return;

    if (_geofences.isEmpty) {
      throw GeofenceException(
        message: 'No geofences to monitor',
      );
    }

    _isMonitoring = true;
    _eventController ??= StreamController<GeofenceEvent>.broadcast();

    // Start listening to location updates
    _locationSubscription = _locationService
        .getLocationStream(
      settings: LocationSettings.batteryOptimized.copyWith(
        distanceFilter: 10, // Check every 10 meters
      ),
    )
        .listen(
      _handleLocationUpdate,
      onError: (error) {
        _eventController?.addError(error);
      },
    );
  }

  @override
  Future<void> stopMonitoring() async {
    _isMonitoring = false;
    await _locationSubscription?.cancel();
    _locationSubscription = null;
  }

  @override
  bool get isMonitoring => _isMonitoring;

  @override
  void dispose() {
    stopMonitoring();
    _eventController?.close();
    _eventController = null;
    _geofences.clear();
    _insideGeofence.clear();
    _enteredAt.clear();
  }

  void _handleLocationUpdate(LocationData location) {
    final now = DateTime.now();

    for (final geofence in _geofences.values) {
      // Skip expired geofences
      if (geofence.isExpired) continue;

      final isInside = isLocationInGeofence(location, geofence);
      final wasInside = _insideGeofence[geofence.id] ?? false;
      final distance = getDistanceToGeofenceCenter(location, geofence);

      // Check for enter event
      if (isInside && !wasInside) {
        _insideGeofence[geofence.id] = true;
        _enteredAt[geofence.id] = now;

        _eventController?.add(
          GeofenceEvent(
            geofence: geofence,
            eventType: GeofenceEventType.enter,
            location: location,
            timestamp: now,
            distanceFromCenter: distance,
          ),
        );
      }
      // Check for exit event
      else if (!isInside && wasInside) {
        _insideGeofence[geofence.id] = false;
        _enteredAt[geofence.id] = null;

        _eventController?.add(
          GeofenceEvent(
            geofence: geofence,
            eventType: GeofenceEventType.exit,
            location: location,
            timestamp: now,
            distanceFromCenter: distance,
          ),
        );
      }
      // Check for dwell event
      else if (isInside && wasInside) {
        final enteredAt = _enteredAt[geofence.id];
        final dwellTimeMillis = geofence.dwellTimeMillis;

        if (enteredAt != null && dwellTimeMillis != null) {
          final dwellDuration = now.difference(enteredAt).inMilliseconds;

          if (dwellDuration >= dwellTimeMillis) {
            _eventController?.add(
              GeofenceEvent(
                geofence: geofence,
                eventType: GeofenceEventType.dwell,
                location: location,
                timestamp: now,
                distanceFromCenter: distance,
              ),
            );

            // Reset entered time to avoid repeated dwell events
            _enteredAt[geofence.id] = now;
          }
        }
      }
    }
  }
}
