import 'package:flutter/foundation.dart';

/// Represents an address from geocoding
@immutable
class MapAddress {
  /// Street name and number
  final String? street;

  /// City name
  final String? city;

  /// State or administrative area
  final String? state;

  /// Country name
  final String? country;

  /// Postal or ZIP code
  final String? postalCode;

  /// Full formatted address string
  final String formattedAddress;

  const MapAddress({
    this.street,
    this.city,
    this.state,
    this.country,
    this.postalCode,
    required this.formattedAddress,
  });

  /// Creates a copy with updated fields
  MapAddress copyWith({
    String? street,
    String? city,
    String? state,
    String? country,
    String? postalCode,
    String? formattedAddress,
  }) {
    return MapAddress(
      street: street ?? this.street,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      postalCode: postalCode ?? this.postalCode,
      formattedAddress: formattedAddress ?? this.formattedAddress,
    );
  }

  @override
  String toString() => formattedAddress;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MapAddress &&
          runtimeType == other.runtimeType &&
          street == other.street &&
          city == other.city &&
          state == other.state &&
          country == other.country &&
          postalCode == other.postalCode &&
          formattedAddress == other.formattedAddress;

  @override
  int get hashCode =>
      street.hashCode ^
      city.hashCode ^
      state.hashCode ^
      country.hashCode ^
      postalCode.hashCode ^
      formattedAddress.hashCode;

  /// Convert to JSON
  Map<String, dynamic> toJson() => {
        'street': street,
        'city': city,
        'state': state,
        'country': country,
        'postalCode': postalCode,
        'formattedAddress': formattedAddress,
      };

  /// Create from JSON
  factory MapAddress.fromJson(Map<String, dynamic> json) => MapAddress(
        street: json['street'] as String?,
        city: json['city'] as String?,
        state: json['state'] as String?,
        country: json['country'] as String?,
        postalCode: json['postalCode'] as String?,
        formattedAddress: json['formattedAddress'] as String,
      );
}
