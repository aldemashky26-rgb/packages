import 'package:geolocator/geolocator.dart' as geo;

import '../exceptions/exceptions.index.dart';
import '../models/models.index.dart';
import 'permission_handler.dart';

/// Implementation of [PermissionHandler] using geolocator package
class GeolocatorPermissionHandler implements PermissionHandler {
  @override
  Future<PermissionStatus> checkPermission() async {
    try {
      final permission = await geo.Geolocator.checkPermission();
      return _mapGeolocatorPermission(permission);
    } catch (e) {
      throw LocationException(
        message: 'Failed to check permission',
        error: e,
      );
    }
  }

  @override
  Future<PermissionStatus> requestPermission() async {
    try {
      final permission = await geo.Geolocator.requestPermission();
      return _mapGeolocatorPermission(permission);
    } catch (e) {
      throw LocationException(
        message: 'Failed to request permission',
        error: e,
      );
    }
  }

  @override
  Future<PermissionStatus> requestBackgroundPermission() async {
    // First check if we have foreground permission
    final currentPermission = await checkPermission();

    if (!currentPermission.isGranted) {
      throw PermissionDeniedException(
        message: 'Foreground permission must be granted first',
      );
    }

    // On Android 10+, background permission is separate
    // On iOS, this would request "Always" permission
    // Note: geolocator doesn't have a separate API for this,
    // so we guide the user to settings
    return openAppSettings().then((_) => checkPermission());
  }

  @override
  Future<bool> shouldShowRequestPermissionRationale() async {
    // geolocator doesn't provide this directly
    // Check if permission is denied but not permanently
    final status = await checkPermission();
    return status == PermissionStatus.denied;
  }

  @override
  Future<bool> openAppSettings() async {
    try {
      return await geo.Geolocator.openAppSettings();
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> isLocationServiceEnabled() async {
    try {
      return await geo.Geolocator.isLocationServiceEnabled();
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> openLocationSettings() async {
    try {
      return await geo.Geolocator.openLocationSettings();
    } catch (e) {
      return false;
    }
  }

  /// Map geolocator permission to our permission status
  PermissionStatus _mapGeolocatorPermission(
    geo.LocationPermission permission,
  ) {
    switch (permission) {
      case geo.LocationPermission.denied:
        return PermissionStatus.denied;
      case geo.LocationPermission.deniedForever:
        return PermissionStatus.deniedForever;
      case geo.LocationPermission.whileInUse:
        return PermissionStatus.grantedWhenInUse;
      case geo.LocationPermission.always:
        return PermissionStatus.grantedAlways;
      case geo.LocationPermission.unableToDetermine:
        return PermissionStatus.notDetermined;
    }
  }
}
