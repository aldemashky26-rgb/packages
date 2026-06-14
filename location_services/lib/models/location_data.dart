import 'package:flutter/foundation.dart';

/// Represents a geographic location with metadata
@immutable
class LocationData {
  /// Latitude in degrees
  final double latitude;

  /// Longitude in degrees
  final double longitude;

  /// Altitude in meters above sea level (null if unavailable)
  final double? altitude;

  /// Accuracy of the location in meters
  final double accuracy;

  /// Altitude accuracy in meters (null if unavailable)
  final double? altitudeAccuracy;

  /// Heading in degrees (0-360, null if unavailable)
  /// 0 = North, 90 = East, 180 = South, 270 = West
  final double? heading;

  /// Heading accuracy in degrees (null if unavailable)
  final double? headingAccuracy;

  /// Speed in meters per second (null if unavailable)
  final double? speed;

  /// Speed accuracy in meters per second (null if unavailable)
  final double? speedAccuracy;

  /// Timestamp when the location was captured
  final DateTime timestamp;

  /// Whether this location was mocked/simulated
  final bool isMocked;

  const LocationData({
    required this.latitude,
    required this.longitude,
    this.altitude,
    required this.accuracy,
    this.altitudeAccuracy,
    this.heading,
    this.headingAccuracy,
    this.speed,
    this.speedAccuracy,
    required this.timestamp,
    this.isMocked = false,
  });

  /// Create from JSON
  factory LocationData.fromJson(Map<String, dynamic> json) {
    return LocationData(
      latitude: json['latitude'] as double,
      longitude: json['longitude'] as double,
      altitude: json['altitude'] as double?,
      accuracy: json['accuracy'] as double,
      altitudeAccuracy: json['altitudeAccuracy'] as double?,
      heading: json['heading'] as double?,
      headingAccuracy: json['headingAccuracy'] as double?,
      speed: json['speed'] as double?,
      speedAccuracy: json['speedAccuracy'] as double?,
      timestamp: DateTime.parse(json['timestamp'] as String),
      isMocked: json['isMocked'] as bool? ?? false,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'altitude': altitude,
      'accuracy': accuracy,
      'altitudeAccuracy': altitudeAccuracy,
      'heading': heading,
      'headingAccuracy': headingAccuracy,
      'speed': speed,
      'speedAccuracy': speedAccuracy,
      'timestamp': timestamp.toIso8601String(),
      'isMocked': isMocked,
    };
  }

  /// Create a copy with modified fields
  LocationData copyWith({
    double? latitude,
    double? longitude,
    double? altitude,
    double? accuracy,
    double? altitudeAccuracy,
    double? heading,
    double? headingAccuracy,
    double? speed,
    double? speedAccuracy,
    DateTime? timestamp,
    bool? isMocked,
  }) {
    return LocationData(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      altitude: altitude ?? this.altitude,
      accuracy: accuracy ?? this.accuracy,
      altitudeAccuracy: altitudeAccuracy ?? this.altitudeAccuracy,
      heading: heading ?? this.heading,
      headingAccuracy: headingAccuracy ?? this.headingAccuracy,
      speed: speed ?? this.speed,
      speedAccuracy: speedAccuracy ?? this.speedAccuracy,
      timestamp: timestamp ?? this.timestamp,
      isMocked: isMocked ?? this.isMocked,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationData &&
          runtimeType == other.runtimeType &&
          latitude == other.latitude &&
          longitude == other.longitude &&
          altitude == other.altitude &&
          accuracy == other.accuracy &&
          altitudeAccuracy == other.altitudeAccuracy &&
          heading == other.heading &&
          headingAccuracy == other.headingAccuracy &&
          speed == other.speed &&
          speedAccuracy == other.speedAccuracy &&
          timestamp == other.timestamp &&
          isMocked == other.isMocked;

  @override
  int get hashCode =>
      latitude.hashCode ^
      longitude.hashCode ^
      altitude.hashCode ^
      accuracy.hashCode ^
      altitudeAccuracy.hashCode ^
      heading.hashCode ^
      headingAccuracy.hashCode ^
      speed.hashCode ^
      speedAccuracy.hashCode ^
      timestamp.hashCode ^
      isMocked.hashCode;

  @override
  String toString() {
    return 'LocationData(lat: $latitude, lng: $longitude, accuracy: $accuracy, timestamp: $timestamp)';
  }
}
