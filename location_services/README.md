# Location Services Package - Setup Guide

The `location_services` package provides **real-time location tracking, geofencing, and geospatial operations** but **no Riverpod providers**. You must create providers in your app to wire dependencies.

## 📦 Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Location services package
  location_services:
    path: ../packages/location_services  # Adjust path as needed
  
  # Required peer dependencies
  geolocator: ^13.0.2
  permission_handler: ^11.3.1
  shared_preferences: ^2.3.3
  flutter_riverpod: ^2.6.1
  riverpod_annotation: ^2.6.1

dev_dependencies:
  build_runner: ^2.4.14
  riverpod_generator: ^2.6.4
```

Then run:
```bash
flutter pub get
```

---

## 🗂️ What's Included

### 1. Location Service
- `LocationService` interface
- `GeolocatorLocationService` implementation
- Current location retrieval
- Continuous location tracking streams
- Last known location access
- Battery-optimized tracking modes

### 2. Permission Management
- `PermissionHandler` interface
- `GeolocatorPermissionHandler` implementation
- Check and request location permissions
- Background location permission handling
- Permission rationale support
- Open settings helpers

### 3. Geofencing
- `GeofenceManager` interface
- `GeofenceManagerImpl` implementation
- Circular geofence support
- Enter/exit/dwell event detection
- Multiple geofence monitoring
- Automatic expiration handling

### 4. Location History
- `LocationHistoryStorage` interface
- `SharedPreferencesLocationHistory` implementation
- Add and retrieve location history
- Time-based filtering
- Automatic limit enforcement
- Clear history operations

### 5. Geospatial Utilities
- Distance calculations (Haversine formula)
- Bearing/heading calculations
- Speed calculations
- Midpoint calculations
- Location validation
- Unit conversions (km/h, mph, etc.)
- Human-readable formatting

### 6. Models & Types
- `LocationData` - Complete location information
- `LocationSettings` - Tracking configuration
- `LocationAccuracy` - Accuracy levels enum
- `Geofence` - Geofence definition
- `GeofenceEvent` - Geofence transition events
- `PermissionStatus` - Permission states

### 7. Exception Handling
- `LocationException` - Base exception
- `PermissionDeniedException` - Permission denied
- `LocationServicesDisabledException` - Services disabled
- `LocationTimeoutException` - Request timeout
- `GeofenceException` - Geofence errors
- `LocationHistoryException` - History errors

---

## 🚀 Setup Instructions

**[Read SETUP Guide →](./SETUP.md)**

This guide covers:
- Platform-specific configuration (Android & iOS)
- Permission setup
- Provider creation
- Foreground service setup (Android)
- Background location setup
- Usage examples
- Troubleshooting

---

## ✨ Features

✅ Real-time location tracking  
✅ Battery-optimized modes  
✅ Geofencing with enter/exit/dwell events  
✅ Location history storage  
✅ Comprehensive permission handling  
✅ Background location support  
✅ Foreground service (Android)  
✅ Distance and bearing calculations  
✅ Speed tracking  
✅ Location validation  
✅ Unit conversions  
✅ Framework-agnostic design  
✅ Type-safe error handling  
✅ Comprehensive test coverage  

---

## 📱 Platform Support

- **Android**: Full support including background tracking and foreground service
- **iOS**: Full support with proper permission handling
- **Battery Optimization**: Multiple accuracy levels for power management

---

## 🏗️ Architecture

This package follows clean architecture principles:
- **Interface-first design**: All services have abstract interfaces
- **Dependency injection**: No hardcoded dependencies
- **Framework agnostic**: No Riverpod inside the package
- **Testable**: All implementations can be mocked

---

## 📝 License

MIT License - see LICENSE file for details
