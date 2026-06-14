/// Location permission status
enum PermissionStatus {
  /// Permission granted
  granted,

  /// Permission denied by user
  denied,

  /// Permission permanently denied (can't request again)
  deniedForever,

  /// Permission restricted (iOS - parental controls, etc.)
  restricted,

  /// Permission not determined yet (iOS)
  notDetermined,

  /// Permission granted only while app is in use (foreground)
  grantedWhenInUse,

  /// Permission granted always (background)
  grantedAlways,
}

extension PermissionStatusExtension on PermissionStatus {
  /// Whether the permission is granted (any level)
  bool get isGranted =>
      this == PermissionStatus.granted ||
      this == PermissionStatus.grantedWhenInUse ||
      this == PermissionStatus.grantedAlways;

  /// Whether the permission is denied
  bool get isDenied =>
      this == PermissionStatus.denied ||
      this == PermissionStatus.deniedForever ||
      this == PermissionStatus.restricted;

  /// Whether permission can be requested
  bool get canRequest =>
      this != PermissionStatus.deniedForever &&
      this != PermissionStatus.restricted;
}
