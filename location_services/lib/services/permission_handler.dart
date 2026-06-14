import '../models/models.index.dart';

/// Interface for handling location permissions
abstract class PermissionHandler {
  /// Check current location permission status
  Future<PermissionStatus> checkPermission();

  /// Request location permission
  /// Returns the new permission status
  Future<PermissionStatus> requestPermission();

  /// Request background location permission (always allow)
  /// On Android, must be called after foreground permission is granted
  /// On iOS, this will request "Always" permission
  Future<PermissionStatus> requestBackgroundPermission();

  /// Check if permission should show rationale
  /// Returns true if we should explain why permission is needed
  Future<bool> shouldShowRequestPermissionRationale();

  /// Open app settings so user can manually grant permission
  Future<bool> openAppSettings();

  /// Check if location services are enabled on device
  Future<bool> isLocationServiceEnabled();

  /// Open device location settings
  Future<bool> openLocationSettings();
}
