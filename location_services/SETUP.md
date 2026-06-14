# Location Services Setup Guide

Complete setup instructions for the `location_services` package.

---

## 📋 Table of Contents

1. [Platform Configuration](#platform-configuration)
2. [Permission Setup](#permission-setup)
3. [Provider Setup](#provider-setup)
4. [Basic Usage](#basic-usage)
5. [Advanced Features](#advanced-features)
6. [Troubleshooting](#troubleshooting)

---

## 1️⃣ Platform Configuration

### Android Configuration

#### Step 1: Update `android/app/src/main/AndroidManifest.xml`

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- Location permissions -->
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
    
    <!-- Background location (Android 10+) -->
    <uses-permission android:name="android.permission.ACCESS_BACKGROUND_LOCATION" />
    
    <!-- Foreground service (Android 9+) -->
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_LOCATION" />

    <application>
        <!-- Your existing application configuration -->
    </application>
</manifest>
```

#### Step 2: Update `android/app/build.gradle`

```gradle
android {
    compileSdkVersion 34  // Or higher

    defaultConfig {
        minSdkVersion 21  // Minimum for geolocator
        targetSdkVersion 34
    }
}
```

### iOS Configuration

#### Step 1: Update `ios/Runner/Info.plist`

```xml
<dict>
    <!-- Location when in use -->
    <key>NSLocationWhenInUseUsageDescription</key>
    <string>This app needs your location to show nearby places and track your activity.</string>
    
    <!-- Location always (background) -->
    <key>NSLocationAlwaysUsageDescription</key>
    <string>This app needs your location in the background to track your activity and send notifications.</string>
    
    <!-- iOS 11+ -->
    <key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
    <string>This app needs your location to track your activity and send notifications.</string>
    
    <!-- Background modes -->
    <key>UIBackgroundModes</key>
    <array>
        <string>location</string>
    </array>
</dict>
```

#### Step 2: Update `ios/Podfile`

```ruby
platform :ios, '12.0'  # Minimum for geolocator
```

---

## 2️⃣ Permission Setup

### Create Permission Helper

Create `lib/core/location/permission_helper.dart`:

```dart
import 'package:location_services/location_services.dart';

class LocationPermissionHelper {
  final PermissionHandler _permissionHandler;

  LocationPermissionHelper(this._permissionHandler);

  /// Check and request location permission with user-friendly flow
  Future<bool> ensureLocationPermission({
    bool requireBackground = false,
  }) async {
    // Check if location services are enabled
    final isEnabled = await _permissionHandler.isLocationServiceEnabled();
    if (!isEnabled) {
      // Show dialog to user
      final shouldOpen = await _showLocationServicesDialog();
      if (shouldOpen) {
        await _permissionHandler.openLocationSettings();
      }
      return false;
    }

    // Check current permission
    final status = await _permissionHandler.checkPermission();

    if (status.isGranted) {
      // If we need background and only have foreground
      if (requireBackground && status == PermissionStatus.grantedWhenInUse) {
        return await _requestBackgroundPermission();
      }
      return true;
    }

    // Check if we should show rationale
    if (await _permissionHandler.shouldShowRequestPermissionRationale()) {
      await _showPermissionRationale();
    }

    // Request permission
    final newStatus = await _permissionHandler.requestPermission();

    if (newStatus == PermissionStatus.deniedForever) {
      // Show dialog to open settings
      await _showPermanentlyDeniedDialog();
      return false;
    }

    if (newStatus.isGranted && requireBackground) {
      return await _requestBackgroundPermission();
    }

    return newStatus.isGranted;
  }

  Future<bool> _requestBackgroundPermission() async {
    await _showBackgroundPermissionRationale();
    final status = await _permissionHandler.requestBackgroundPermission();
    return status == PermissionStatus.grantedAlways;
  }

  Future<bool> _showLocationServicesDialog() async {
    // Show your dialog implementation
    // Return true if user wants to open settings
    return false;
  }

  Future<void> _showPermissionRationale() async {
    // Show your rationale dialog
  }

  Future<void> _showBackgroundPermissionRationale() async {
    // Explain why background permission is needed
  }

  Future<void> _showPermanentlyDeniedDialog() async {
    // Show dialog with option to open settings
  }
}
```

---

## 3️⃣ Provider Setup

### Create `lib/core/location/location_providers.dart`

```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:location_services/location_services.dart';

part 'location_providers.g.dart';

/// Provider for permission handler
@Riverpod(keepAlive: true)
PermissionHandler permissionHandler(PermissionHandlerRef ref) {
  return GeolocatorPermissionHandler();
}

/// Provider for location service
@Riverpod(keepAlive: true)
LocationService locationService(LocationServiceRef ref) {
  return GeolocatorLocationService();
}

/// Provider for location history storage
@Riverpod(keepAlive: true)
Future<LocationHistoryStorage> locationHistoryStorage(
  LocationHistoryStorageRef ref,
) async {
  final prefs = await SharedPreferences.getInstance();
  return SharedPreferencesLocationHistory(prefs);
}

/// Provider for geofence manager
@Riverpod(keepAlive: true)
GeofenceManager geofenceManager(GeofenceManagerRef ref) {
  final locationService = ref.watch(locationServiceProvider);
  return GeofenceManagerImpl(locationService);
}

/// Provider for current location stream
@riverpod
Stream<LocationData> currentLocationStream(
  CurrentLocationStreamRef ref, {
  LocationSettings? settings,
}) {
  final locationService = ref.watch(locationServiceProvider);
  return locationService.getLocationStream(settings: settings);
}

/// Provider for geofence events
@riverpod
Stream<GeofenceEvent> geofenceEventStream(GeofenceEventStreamRef ref) {
  final manager = ref.watch(geofenceManagerProvider);
  return manager.geofenceEventStream;
}
```

### Generate providers

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## 4️⃣ Basic Usage

### Getting Current Location

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:location_services/location_services.dart';

class LocationExample extends ConsumerWidget {
  const LocationExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ElevatedButton(
      onPressed: () async {
        final locationService = ref.read(locationServiceProvider);
        
        try {
          final location = await locationService.getCurrentLocation(
            settings: LocationSettings.highAccuracy,
          );
          
          print('Location: ${location.latitude}, ${location.longitude}');
          print('Accuracy: ${location.accuracy}m');
          print('Speed: ${location.speed}m/s');
        } on PermissionDeniedException {
          // Handle permission denied
        } on LocationServicesDisabledException {
          // Handle services disabled
        } catch (e) {
          // Handle other errors
        }
      },
      child: const Text('Get Location'),
    );
  }
}
```

### Tracking Location Stream

```dart
class LocationTrackingWidget extends ConsumerWidget {
  const LocationTrackingWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationStream = ref.watch(
      currentLocationStreamProvider(
        settings: LocationSettings.batteryOptimized,
      ),
    );

    return locationStream.when(
      data: (location) => Text(
        'Lat: ${location.latitude.toStringAsFixed(6)}\n'
        'Lng: ${location.longitude.toStringAsFixed(6)}\n'
        'Accuracy: ${location.accuracy.toStringAsFixed(1)}m',
      ),
      loading: () => const CircularProgressIndicator(),
      error: (error, stack) => Text('Error: $error'),
    );
  }
}
```

### Using Location History

```dart
Future<void> saveLocationHistory(WidgetRef ref) async {
  final storage = await ref.read(locationHistoryStorageProvider.future);
  final locationService = ref.read(locationServiceProvider);
  
  // Start tracking and save to history
  locationService
      .getLocationStream(settings: LocationSettings.backgroundTracking)
      .listen((location) async {
    await storage.addLocation(location);
  });
}

Future<void> viewLocationHistory(WidgetRef ref) async {
  final storage = await ref.read(locationHistoryStorageProvider.future);
  
  // Get last 50 locations
  final locations = await storage.getLastNLocations(50);
  
  // Get locations from today
  final today = DateTime.now();
  final todayStart = DateTime(today.year, today.month, today.day);
  final todayLocations = await storage.getLocationsByTimeRange(
    todayStart,
    today,
  );
  
  // Calculate total distance
  final totalDistance = LocationUtils.calculateTotalDistance(todayLocations);
  print('Distance today: ${LocationUtils.formatDistance(totalDistance)}');
}
```

---

## 5️⃣ Advanced Features

### Setting Up Geofences

```dart
Future<void> setupGeofence(WidgetRef ref) async {
  final geofenceManager = ref.read(geofenceManagerProvider);
  
  // Create a geofence
  final geofence = Geofence(
    id: 'home',
    latitude: 37.7749,
    longitude: -122.4194,
    radius: 100, // 100 meters
    dwellTimeMillis: 60000, // 1 minute for dwell event
    metadata: {'name': 'Home', 'type': 'residence'},
  );
  
  // Add geofence
  await geofenceManager.addGeofence(geofence);
  
  // Start monitoring
  await geofenceManager.startMonitoring();
  
  // Listen to events
  ref.listen(geofenceEventStreamProvider, (previous, next) {
    next.when(
      data: (event) {
        switch (event.eventType) {
          case GeofenceEventType.enter:
            print('Entered ${event.geofence.id}');
            break;
          case GeofenceEventType.exit:
            print('Exited ${event.geofence.id}');
            break;
          case GeofenceEventType.dwell:
            print('Dwelling in ${event.geofence.id}');
            break;
        }
      },
      loading: () {},
      error: (error, stack) => print('Geofence error: $error'),
    );
  });
}
```

### Battery-Optimized Tracking

```dart
// For background tracking
final backgroundSettings = LocationSettings.backgroundTracking.copyWith(
  distanceFilter: 100, // Only update every 100 meters
  timeInterval: 60000, // Or every minute
  pauseLocationUpdatesAutomatically: true,
);

// For navigation
final navigationSettings = LocationSettings.navigation.copyWith(
  distanceFilter: 5, // Update every 5 meters
  timeInterval: 1000, // Or every second
);

// Custom settings
final customSettings = LocationSettings(
  accuracy: LocationAccuracy.medium,
  distanceFilter: 50,
  timeInterval: 30000,
  useForegroundService: true, // Android
  foregroundNotificationTitle: 'Tracking Location',
  foregroundNotificationText: 'Your location is being tracked',
);
```

### Using Location Utils

```dart
import 'package:location_services/location_services.dart';

void demonstrateUtils() {
  final location1 = LocationData(
    latitude: 37.7749,
    longitude: -122.4194,
    accuracy: 10,
    timestamp: DateTime.now(),
  );
  
  final location2 = LocationData(
    latitude: 37.7849,
    longitude: -122.4094,
    accuracy: 10,
    timestamp: DateTime.now().add(const Duration(seconds: 60)),
  );
  
  // Calculate distance
  final distance = LocationUtils.calculateDistance(location1, location2);
  print('Distance: ${LocationUtils.formatDistance(distance)}');
  
  // Calculate bearing
  final bearing = LocationUtils.calculateBearing(location1, location2);
  print('Bearing: $bearing° (${LocationUtils.bearingToCompassDirection(bearing)})');
  
  // Calculate speed
  final speed = LocationUtils.calculateSpeed(location1, location2);
  if (speed != null) {
    print('Speed: ${LocationUtils.formatSpeed(speed)}');
  }
  
  // Calculate midpoint
  final midpoint = LocationUtils.calculateMidpoint(location1, location2);
  print('Midpoint: ${midpoint.latitude}, ${midpoint.longitude}');
  
  // Check if in radius
  final isNearby = LocationUtils.isLocationInRadius(
    location2,
    location1,
    500, // 500 meters
  );
  print('Is nearby: $isNearby');
}
```

---

## 6️⃣ Troubleshooting

### Location Permission Issues

**Problem**: Permission denied

**Solution**:
- Check platform configuration files
- Ensure permission strings are descriptive
- Request permission before accessing location
- Handle `deniedForever` status by directing to settings

### Location Services Disabled

**Problem**: Location services are off

**Solution**:
```dart
final isEnabled = await locationService.isLocationServiceEnabled();
if (!isEnabled) {
  await locationService.openLocationSettings();
}
```

### Background Location Not Working

**Android**:
- Request `ACCESS_BACKGROUND_LOCATION` permission
- Use foreground service with notification
- Ensure `useForegroundService: true` in settings

**iOS**:
- Request "Always" permission
- Add background modes in Info.plist
- Explain to user why background access is needed

### Battery Drain

**Solution**:
- Use `LocationSettings.batteryOptimized`
- Increase `distanceFilter` (e.g., 50-100 meters)
- Increase `timeInterval` (e.g., 30-60 seconds)
- Enable `pauseLocationUpdatesAutomatically`
- Use `LocationAccuracy.medium` or `LocationAccuracy.low`

### Foreground Service Crashes (Android)

**Solution**:
- Add `FOREGROUND_SERVICE` permission
- Add `FOREGROUND_SERVICE_LOCATION` permission (Android 14+)
- Provide notification title and text in settings
- Target API 34 or higher

### Geofence Not Triggering

**Solution**:
- Ensure geofences are added before calling `startMonitoring()`
- Check geofence radius (minimum ~50-100 meters recommended)
- Verify location permissions are granted
- Test with actual device movement (not just coordinate changes)

---

## 📚 Additional Resources

- [Geolocator Documentation](https://pub.dev/packages/geolocator)
- [Permission Handler Documentation](https://pub.dev/packages/permission_handler)
- [Android Location Best Practices](https://developer.android.com/training/location)
- [iOS Location Best Practices](https://developer.apple.com/documentation/corelocation)

---

## 🎯 Best Practices

1. **Always check permissions** before accessing location
2. **Use appropriate accuracy levels** for your use case
3. **Implement battery optimization** for background tracking
4. **Provide clear rationale** for permission requests
5. **Handle all exception types** gracefully
6. **Test on real devices** for accurate results
7. **Clean up resources** by calling `dispose()` when done
8. **Use foreground service** for reliable background tracking on Android
9. **Set reasonable geofence radius** (50-100m minimum)
10. **Monitor battery usage** and adjust settings accordingly
