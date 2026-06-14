import 'dart:async';
import 'dart:math';

import 'package:geolocator/geolocator.dart' as geo;

import '../exceptions/exceptions.index.dart';
import '../models/models.index.dart';
import 'location_service.dart';

/// Implementation of [LocationService] using geolocator package
class GeolocatorLocationService implements LocationService {
  StreamController<LocationData>? _locationStreamController;
  StreamSubscription<geo.Position>? _positionStreamSubscription;

  @override
  Future<bool> isLocationServiceEnabled() async {
    return await geo.Geolocator.isLocationServiceEnabled();
  }

  @override
  Future<LocationData> getCurrentLocation({
    LocationSettings? settings,
  }) async {
    // Check if location services are enabled
    final isEnabled = await isLocationServiceEnabled();
    if (!isEnabled) {
      throw LocationServicesDisabledException();
    }

    try {
      final locationSettings = _mapToGeolocatorSettings(settings);
      final position = await geo.Geolocator.getCurrentPosition(
        locationSettings: locationSettings,
      ).timeout(
        Duration(
          milliseconds: settings?.timeout ?? 30000,
        ),
        onTimeout: () {
          throw LocationTimeoutException();
        },
      );

      return _mapPositionToLocationData(position);
    } on geo.PermissionDeniedException {
      throw PermissionDeniedException();
    } on geo.LocationServiceDisabledException {
      throw LocationServicesDisabledException();
    } on TimeoutException {
      throw LocationTimeoutException();
    } catch (e) {
      throw LocationException(
        message: 'Failed to get current location',
        error: e,
      );
    }
  }

  @override
  Future<LocationData?> getLastKnownLocation() async {
    try {
      final position = await geo.Geolocator.getLastKnownPosition();
      if (position == null) return null;
      return _mapPositionToLocationData(position);
    } catch (e) {
      // Return null if we can't get last known location
      return null;
    }
  }

  @override
  Stream<LocationData> getLocationStream({
    LocationSettings? settings,
  }) {
    // Close existing stream if any
    _closeStream();

    _locationStreamController = StreamController<LocationData>.broadcast(
      onCancel: _closeStream,
    );

    // Check location service first
    isLocationServiceEnabled().then((isEnabled) {
      if (!isEnabled) {
        _locationStreamController?.addError(
          LocationServicesDisabledException(),
        );
        return;
      }

      final locationSettings = _mapToGeolocatorSettings(settings);

      _positionStreamSubscription = geo.Geolocator.getPositionStream(
        locationSettings: locationSettings,
      ).listen(
        (position) {
          final locationData = _mapPositionToLocationData(position);
          _locationStreamController?.add(locationData);
        },
        onError: (error) {
          if (error is geo.PermissionDeniedException) {
            _locationStreamController?.addError(PermissionDeniedException());
          } else if (error is geo.LocationServiceDisabledException) {
            _locationStreamController?.addError(
              LocationServicesDisabledException(),
            );
          } else {
            _locationStreamController?.addError(
              LocationTrackingException(error: error),
            );
          }
        },
      );
    });

    return _locationStreamController!.stream;
  }

  @override
  double calculateDistance(LocationData start, LocationData end) {
    return geo.Geolocator.distanceBetween(
      start.latitude,
      start.longitude,
      end.latitude,
      end.longitude,
    );
  }

  @override
  double calculateBearing(LocationData start, LocationData end) {
    return geo.Geolocator.bearingBetween(
      start.latitude,
      start.longitude,
      end.latitude,
      end.longitude,
    );
  }

  @override
  double? calculateSpeed(LocationData start, LocationData end) {
    final timeDiff = end.timestamp.difference(start.timestamp).inMilliseconds;

    // If time difference is too small, return null
    if (timeDiff < 100) return null;

    final distance = calculateDistance(start, end);
    final timeInSeconds = timeDiff / 1000.0;

    return distance / timeInSeconds;
  }

  @override
  Future<bool> openLocationSettings() async {
    return await geo.Geolocator.openLocationSettings();
  }

  @override
  Future<bool> openAppSettings() async {
    return await geo.Geolocator.openAppSettings();
  }

  @override
  void dispose() {
    _closeStream();
  }

  void _closeStream() {
    _positionStreamSubscription?.cancel();
    _positionStreamSubscription = null;
    _locationStreamController?.close();
    _locationStreamController = null;
  }

  /// Map our LocationSettings to geolocator settings
  geo.LocationSettings _mapToGeolocatorSettings(LocationSettings? settings) {
    if (settings == null) {
      return const geo.LocationSettings();
    }

    return geo.LocationSettings(
      accuracy: _mapAccuracy(settings.accuracy),
      distanceFilter: settings.distanceFilter.toInt(),
      timeLimit: settings.timeout > 0
          ? Duration(milliseconds: settings.timeout)
          : null,
    );
  }

  /// Map our LocationAccuracy to geolocator accuracy
  geo.LocationAccuracy _mapAccuracy(LocationAccuracy accuracy) {
    switch (accuracy) {
      case LocationAccuracy.lowest:
        return geo.LocationAccuracy.lowest;
      case LocationAccuracy.low:
        return geo.LocationAccuracy.low;
      case LocationAccuracy.medium:
        return geo.LocationAccuracy.medium;
      case LocationAccuracy.high:
        return geo.LocationAccuracy.high;
      case LocationAccuracy.best:
        return geo.LocationAccuracy.best;
      case LocationAccuracy.bestForNavigation:
        return geo.LocationAccuracy.bestForNavigation;
    }
  }

  /// Map geolocator Position to our LocationData
  LocationData _mapPositionToLocationData(geo.Position position) {
    return LocationData(
      latitude: position.latitude,
      longitude: position.longitude,
      altitude: position.altitude,
      accuracy: position.accuracy,
      altitudeAccuracy: position.altitudeAccuracy,
      heading: position.heading,
      headingAccuracy: position.headingAccuracy,
      speed: position.speed,
      speedAccuracy: position.speedAccuracy,
      timestamp: position.timestamp,
      isMocked: position.isMocked,
    );
  }
}
