# Changelog

All notable changes to the location_services package will be documented in this file.

## [0.0.1] - 2026-01-26

### Added
* **Location Service** - Real-time location tracking and streams
  - `LocationService` interface
  - `GeolocatorLocationService` implementation
  - Continuous location tracking with customizable settings
  - Battery-optimized tracking modes
  - Location update throttling

* **Permission Management** - Comprehensive permission handling
  - `PermissionHandler` interface
  - Platform-specific permission checking
  - Request flow with rationale support
  - Background location permission handling

* **Geofencing** - Geofence monitoring and event handling
  - `GeofenceManager` interface
  - `GeofenceManagerImpl` implementation
  - Circular geofence support
  - Enter/exit/dwell event detection
  - Multiple geofence monitoring

* **Location Models** - Type-safe location data structures
  - `LocationData` - Position with metadata
  - `LocationSettings` - Tracking configuration
  - `Geofence` - Geofence definition
  - `GeofenceEvent` - Geofence transition events
  - `LocationAccuracy` - Accuracy levels enum

* **Location History** - Location storage and retrieval
  - `LocationHistoryStorage` interface
  - `SharedPreferencesLocationHistory` implementation
  - Add, retrieve, clear history
  - Automatic limit enforcement

* **Utilities** - Geospatial calculations
  - Distance calculations (Haversine formula)
  - Bearing calculations
  - Speed calculations
  - Coordinate validation

* **Exception Handling** - Comprehensive error types
  - `LocationException` - Base exception
  - `PermissionDeniedException`
  - `LocationServicesDisabledException`
  - `LocationTimeoutException`
  - `GeofenceException`

* **Documentation**
  - Comprehensive README with features overview
  - Detailed SETUP guide with platform configuration
  - Provider implementation guide for app-level setup
  - Code examples and troubleshooting

### Platform Support
- Android: Foreground and background location tracking
- iOS: Location tracking with proper permission handling
- Battery optimization strategies included
