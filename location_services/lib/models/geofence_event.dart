import 'package:flutter/foundation.dart';

import 'geofence.dart';
import 'location_data.dart';

/// Type of geofence transition
enum GeofenceEventType {
  /// Entered the geofence region
  enter,

  /// Exited the geofence region
  exit,

  /// Dwelling inside the geofence region
  dwell,
}

/// Represents a geofence transition event
@immutable
class GeofenceEvent {
  /// The geofence that triggered the event
  final Geofence geofence;

  /// Type of transition
  final GeofenceEventType eventType;

  /// Location when the event occurred
  final LocationData location;

  /// Timestamp of the event
  final DateTime timestamp;

  /// Distance from geofence center in meters
  final double distanceFromCenter;

  const GeofenceEvent({
    required this.geofence,
    required this.eventType,
    required this.location,
    required this.timestamp,
    required this.distanceFromCenter,
  });

  /// Create from JSON
  factory GeofenceEvent.fromJson(Map<String, dynamic> json) {
    return GeofenceEvent(
      geofence: Geofence.fromJson(json['geofence'] as Map<String, dynamic>),
      eventType: GeofenceEventType.values.firstWhere(
        (e) => e.name == json['eventType'],
      ),
      location: LocationData.fromJson(json['location'] as Map<String, dynamic>),
      timestamp: DateTime.parse(json['timestamp'] as String),
      distanceFromCenter: json['distanceFromCenter'] as double,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'geofence': geofence.toJson(),
      'eventType': eventType.name,
      'location': location.toJson(),
      'timestamp': timestamp.toIso8601String(),
      'distanceFromCenter': distanceFromCenter,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GeofenceEvent &&
          runtimeType == other.runtimeType &&
          geofence == other.geofence &&
          eventType == other.eventType &&
          timestamp == other.timestamp;

  @override
  int get hashCode =>
      geofence.hashCode ^ eventType.hashCode ^ timestamp.hashCode;

  @override
  String toString() {
    return 'GeofenceEvent(geofence: ${geofence.id}, type: $eventType, distance: ${distanceFromCenter.toStringAsFixed(1)}m)';
  }
}
