/// Location accuracy levels for battery optimization
enum LocationAccuracy {
  /// Lowest accuracy, best for battery (~3km)
  /// Use for background tracking or when precision isn't critical
  lowest,

  /// Low accuracy, good battery life (~1km)
  /// Suitable for city-level tracking
  low,

  /// Balanced accuracy and battery (~100m)
  /// Good default for most use cases
  medium,

  /// High accuracy (~10-20m)
  /// Uses WiFi, cell, and GPS
  high,

  /// Best accuracy possible (~5m or better)
  /// Heavy battery drain, uses all available sensors
  /// Use only when precise location is critical
  best,

  /// Reduced accuracy for battery optimization in background
  /// Platform may automatically reduce accuracy
  bestForNavigation;

  /// Description of the accuracy level
  String get description {
    switch (this) {
      case LocationAccuracy.lowest:
        return 'Lowest accuracy (~3km), best battery life';
      case LocationAccuracy.low:
        return 'Low accuracy (~1km), good battery life';
      case LocationAccuracy.medium:
        return 'Medium accuracy (~100m), balanced';
      case LocationAccuracy.high:
        return 'High accuracy (~10-20m), more battery usage';
      case LocationAccuracy.best:
        return 'Best accuracy (~5m), heavy battery usage';
      case LocationAccuracy.bestForNavigation:
        return 'Optimized for navigation, adaptive accuracy';
    }
  }

  /// Approximate accuracy radius in meters
  double get approximateAccuracyMeters {
    switch (this) {
      case LocationAccuracy.lowest:
        return 3000;
      case LocationAccuracy.low:
        return 1000;
      case LocationAccuracy.medium:
        return 100;
      case LocationAccuracy.high:
        return 15;
      case LocationAccuracy.best:
        return 5;
      case LocationAccuracy.bestForNavigation:
        return 10;
    }
  }
}
