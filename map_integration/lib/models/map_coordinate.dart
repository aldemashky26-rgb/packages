import 'package:flutter/foundation.dart';

/// Represents a geographic coordinate (latitude, longitude)
@immutable
class MapCoordinate {
  /// Latitude in degrees (-90 to 90)
  final double latitude;

  /// Longitude in degrees (-180 to 180)
  final double longitude;

  const MapCoordinate({
    required this.latitude,
    required this.longitude,
  });

  /// Creates a copy with updated fields
  MapCoordinate copyWith({
    double? latitude,
    double? longitude,
  }) {
    return MapCoordinate(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  /// Check if coordinates are valid
  bool get isValid =>
      latitude >= -90 &&
      latitude <= 90 &&
      longitude >= -180 &&
      longitude <= 180;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MapCoordinate &&
          runtimeType == other.runtimeType &&
          latitude == other.latitude &&
          longitude == other.longitude;

  @override
  int get hashCode => latitude.hashCode ^ longitude.hashCode;

  @override
  String toString() => 'MapCoordinate($latitude, $longitude)';

  /// Convert to JSON
  Map<String, dynamic> toJson() => {
        'latitude': latitude,
        'longitude': longitude,
      };

  /// Create from JSON
  factory MapCoordinate.fromJson(Map<String, dynamic> json) => MapCoordinate(
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
      );

  /// Create from latitude/longitude list [lat, lng]
  factory MapCoordinate.fromList(List<double> coords) {
    if (coords.length < 2) {
      throw ArgumentError('List must contain at least 2 elements [lat, lng]');
    }
    return MapCoordinate(latitude: coords[0], longitude: coords[1]);
  }

  /// Convert to list [latitude, longitude]
  List<double> toList() => [latitude, longitude];
}
