import 'package:flutter/foundation.dart';

/// Represents a circular geofence region
@immutable
class Geofence {
  /// Unique identifier for the geofence
  final String id;

  /// Center latitude in degrees
  final double latitude;

  /// Center longitude in degrees
  final double longitude;

  /// Radius in meters
  final double radius;

  /// Optional metadata for the geofence
  final Map<String, dynamic>? metadata;

  /// Expiration time for the geofence (null = never expires)
  final DateTime? expiresAt;

  /// Minimum dwell time in milliseconds before triggering dwell event
  final int? dwellTimeMillis;

  const Geofence({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.radius,
    this.metadata,
    this.expiresAt,
    this.dwellTimeMillis,
  });

  /// Check if geofence is expired
  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }

  /// Create from JSON
  factory Geofence.fromJson(Map<String, dynamic> json) {
    return Geofence(
      id: json['id'] as String,
      latitude: json['latitude'] as double,
      longitude: json['longitude'] as double,
      radius: json['radius'] as double,
      metadata: json['metadata'] as Map<String, dynamic>?,
      expiresAt: json['expiresAt'] != null
          ? DateTime.parse(json['expiresAt'] as String)
          : null,
      dwellTimeMillis: json['dwellTimeMillis'] as int?,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'latitude': latitude,
      'longitude': longitude,
      'radius': radius,
      'metadata': metadata,
      'expiresAt': expiresAt?.toIso8601String(),
      'dwellTimeMillis': dwellTimeMillis,
    };
  }

  /// Create a copy with modified fields
  Geofence copyWith({
    String? id,
    double? latitude,
    double? longitude,
    double? radius,
    Map<String, dynamic>? metadata,
    DateTime? expiresAt,
    int? dwellTimeMillis,
  }) {
    return Geofence(
      id: id ?? this.id,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      radius: radius ?? this.radius,
      metadata: metadata ?? this.metadata,
      expiresAt: expiresAt ?? this.expiresAt,
      dwellTimeMillis: dwellTimeMillis ?? this.dwellTimeMillis,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Geofence &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          latitude == other.latitude &&
          longitude == other.longitude &&
          radius == other.radius;

  @override
  int get hashCode =>
      id.hashCode ^
      latitude.hashCode ^
      longitude.hashCode ^
      radius.hashCode;

  @override
  String toString() {
    return 'Geofence(id: $id, lat: $latitude, lng: $longitude, radius: $radius)';
  }
}
