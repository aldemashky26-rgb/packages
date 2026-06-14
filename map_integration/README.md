# Map Integration Package

A Flutter package for platform-agnostic map integration with support for Google Maps, markers, geocoding, and location services. This package provides **infrastructure and interfaces** but **no Riverpod providers** - you wire dependencies at the app level.

## Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Map Integration package
  map_integration:
    path: ../packages/map_integration
  
  # Required peer dependencies
  google_maps_flutter: ^2.10.0
  geolocator: ^13.0.2
  geocoding: ^3.0.0
  flutter_riverpod: ^3.0.3
  riverpod_annotation: ^3.0.3

dev_dependencies:
  build_runner: ^2.4.14
  riverpod_generator: ^3.0.3
```

Then run:
```bash
flutter pub get
```

---

## What's Included

### 1. Map Controller Interface
- Platform-agnostic map controller
- Camera position control
- Marker management
- Polyline drawing
- Map styling

### 2. Models
- `MapCoordinate` - Latitude/longitude wrapper
- `MapBounds` - Geographic bounding box
- `MapCameraPosition` - Camera configuration
- `MapMarkerData` - Marker information
- `MapPolylineData` - Polyline configuration
- `MapAddress` - Geocoding address result

### 3. Geocoding Service
- Address to coordinates conversion
- Reverse geocoding
- Place search functionality

### 4. Utilities
- Distance calculations (Haversine formula)
- Bearing calculations
- Midpoint calculations
- Bounding box calculations
- Coordinate movement utilities

### 5. Widgets
- `LocationPicker` - Location selection UI
- Google Maps controller implementation

### 6. Map Themes
- Standard, Silver, Retro, Dark, Night, Aubergine themes

---

## Setup Instructions

**[Read Setup Guide →](./SETUP.md)**

---

## Quick Example

```dart
import 'package:map_integration/map_integration.dart';

// Calculate distance
final distance = CoordinateUtils.calculateDistance(
  MapCoordinate(latitude: 37.7749, longitude: -122.4194), // SF
  MapCoordinate(latitude: 34.0522, longitude: -118.2437), // LA
);
print('Distance: ${distance / 1000} km');

// Geocode address
final geocoding = GeocodingServiceImpl();
final coordinate = await geocoding.geocodeAddress('1600 Amphitheatre Parkway');

// Reverse geocode
final address = await geocoding.reverseGeocode(
  MapCoordinate(latitude: 37.4220, longitude: -122.0841),
);
print('Address: ${address?.formattedAddress}');
```

---

## Features

✅ Platform-agnostic map controller interface  
✅ Google Maps implementation  
✅ Marker clustering support (interface ready)  
✅ Polyline drawing with customization  
✅ Geocoding and reverse geocoding  
✅ Distance and bearing calculations  
✅ Location picker widget  
✅ Map theming utilities  
✅ Comprehensive exception handling  

---

## Architecture

This package follows clean architecture principles:
- **Framework Agnostic**: No Riverpod providers inside the package
- **Interface-First**: Abstract `MapController` and `GeocodingService`
- **Multiple Implementations**: Easy to add Mapbox, Apple Maps, etc.
- **Type Safe**: Strongly typed models and utilities

---

## Copyright

Developed, engineered, studied and maintained by AdnanKuZ  
GitLab: https://gitlab.com/AdnanKuZ  
Email: adnankuza@gmail.com
