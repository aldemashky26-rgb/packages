import 'location_accuracy.dart';

/// Configuration for location tracking
class LocationSettings {
  /// Desired accuracy level
  final LocationAccuracy accuracy;

  /// Minimum distance in meters before updates (0 = every update)
  final double distanceFilter;

  /// Minimum time between updates in milliseconds (0 = no throttle)
  final int timeInterval;

  /// Enable foreground service on Android (required for background tracking)
  final bool useForegroundService;

  /// Notification title for foreground service (Android only)
  final String? foregroundNotificationTitle;

  /// Notification text for foreground service (Android only)
  final String? foregroundNotificationText;

  /// Timeout for location requests in milliseconds (0 = no timeout)
  final int timeout;

  /// Whether to pause updates when location hasn't changed
  final bool pauseLocationUpdatesAutomatically;

  /// Show background location indicator (iOS)
  final bool showBackgroundLocationIndicator;

  const LocationSettings({
    this.accuracy = LocationAccuracy.high,
    this.distanceFilter = 0,
    this.timeInterval = 0,
    this.useForegroundService = false,
    this.foregroundNotificationTitle,
    this.foregroundNotificationText,
    this.timeout = 0,
    this.pauseLocationUpdatesAutomatically = false,
    this.showBackgroundLocationIndicator = false,
  });

  /// Default settings for high-accuracy tracking
  static const LocationSettings highAccuracy = LocationSettings(
    accuracy: LocationAccuracy.best,
    distanceFilter: 0,
    timeInterval: 1000,
  );

  /// Default settings for battery-optimized tracking
  static const LocationSettings batteryOptimized = LocationSettings(
    accuracy: LocationAccuracy.medium,
    distanceFilter: 50,
    timeInterval: 10000,
    pauseLocationUpdatesAutomatically: true,
  );

  /// Default settings for background tracking
  static const LocationSettings backgroundTracking = LocationSettings(
    accuracy: LocationAccuracy.medium,
    distanceFilter: 100,
    timeInterval: 30000,
    useForegroundService: true,
    pauseLocationUpdatesAutomatically: true,
  );

  /// Default settings for navigation
  static const LocationSettings navigation = LocationSettings(
    accuracy: LocationAccuracy.bestForNavigation,
    distanceFilter: 10,
    timeInterval: 1000,
  );

  /// Create a copy with modified fields
  LocationSettings copyWith({
    LocationAccuracy? accuracy,
    double? distanceFilter,
    int? timeInterval,
    bool? useForegroundService,
    String? foregroundNotificationTitle,
    String? foregroundNotificationText,
    int? timeout,
    bool? pauseLocationUpdatesAutomatically,
    bool? showBackgroundLocationIndicator,
  }) {
    return LocationSettings(
      accuracy: accuracy ?? this.accuracy,
      distanceFilter: distanceFilter ?? this.distanceFilter,
      timeInterval: timeInterval ?? this.timeInterval,
      useForegroundService: useForegroundService ?? this.useForegroundService,
      foregroundNotificationTitle:
          foregroundNotificationTitle ?? this.foregroundNotificationTitle,
      foregroundNotificationText:
          foregroundNotificationText ?? this.foregroundNotificationText,
      timeout: timeout ?? this.timeout,
      pauseLocationUpdatesAutomatically: pauseLocationUpdatesAutomatically ??
          this.pauseLocationUpdatesAutomatically,
      showBackgroundLocationIndicator: showBackgroundLocationIndicator ??
          this.showBackgroundLocationIndicator,
    );
  }

  @override
  String toString() {
    return 'LocationSettings(accuracy: $accuracy, distanceFilter: $distanceFilter, timeInterval: $timeInterval)';
  }
}
