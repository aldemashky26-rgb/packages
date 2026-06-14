## 🚀 Setup Instructions

### 1️⃣ Android Configuration

#### Step 1: Add Google Maps API Key

Edit `android/app/src/main/AndroidManifest.xml`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <application
        android:label="your_app"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher">
        
        <!-- Add Google Maps API Key -->
        <meta-data
            android:name="com.google.android.geo.API_KEY"
            android:value="YOUR_GOOGLE_MAPS_API_KEY"/>
        
        <activity
            android:name=".MainActivity"
            ...>
        </activity>
    </application>
</manifest>
```

#### Step 2: Set Minimum SDK Version

Edit `android/app/build.gradle`:

```gradle
android {
    defaultConfig {
        minSdkVersion 21  // Google Maps requires minimum SDK 21
    }
}
```

---

### 2️⃣ iOS Configuration

#### Step 1: Add Google Maps API Key

Edit `ios/Runner/AppDelegate.swift`:

```swift
import UIKit
import Flutter
import GoogleMaps

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Add this line with your API key
    GMSServices.provideAPIKey("YOUR_GOOGLE_MAPS_API_KEY")
    
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

#### Step 2: Update Info.plist

Edit `ios/Runner/Info.plist` to add location permissions:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs access to location when in use.</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>This app needs access to location in the background.</string>
```

#### Step 3: Set Minimum iOS Version

Edit `ios/Podfile`:

```ruby
platform :ios, '12.0'  # Google Maps requires iOS 12.0+
```

---

### 3️⃣ Provider Setup

#### Step 1: Create `lib/core/map/map_providers.dart`

```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:map_integration/map_integration.dart';

part 'map_providers.g.dart';

/// Provider for geocoding service
@Riverpod(keepAlive: true)
GeocodingService geocodingService(GeocodingServiceRef ref) {
  return GeocodingServiceImpl();
}

/// Provider for map controller (per-screen instance)
@riverpod
GoogleMapController googleMapController(GoogleMapControllerRef ref) {
  final controller = GoogleMapController();
  ref.onDispose(() => controller.dispose());
  return controller;
}
```

#### Step 2: Generate Providers

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

### 4️⃣ Basic Usage in Widget

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gm;
import 'package:map_integration/map_integration.dart';

import 'core/map/map_providers.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  static const _initialPosition = MapCoordinate(
    latitude: 37.7749,
    longitude: -122.4194,
  );

  @override
  Widget build(BuildContext context) {
    final mapController = ref.watch(googleMapControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Map Example')),
      body: gm.GoogleMap(
        initialCameraPosition: gm.CameraPosition(
          target: gm.LatLng(
            _initialPosition.latitude,
            _initialPosition.longitude,
          ),
          zoom: 12,
        ),
        onMapCreated: (controller) {
          mapController.initialize(controller);
        },
        markers: mapController.markers,
        polylines: mapController.polylines,
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addMarker(mapController),
        child: const Icon(Icons.add_location),
      ),
    );
  }

  Future<void> _addMarker(GoogleMapController controller) async {
    await controller.addMarker(
      MapMarkerData(
        id: 'marker_1',
        position: _initialPosition,
        title: 'San Francisco',
        snippet: 'A beautiful city',
      ),
    );
  }
}
```

---

### 5️⃣ Using Geocoding

```dart
class GeocodingExample extends ConsumerWidget {
  const GeocodingExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final geocoding = ref.watch(geocodingServiceProvider);

    return ElevatedButton(
      onPressed: () async {
        // Geocode address to coordinates
        final coordinate = await geocoding.geocodeAddress(
          '1600 Amphitheatre Parkway, Mountain View, CA',
        );

        if (coordinate != null) {
          print('Coordinates: ${coordinate.latitude}, ${coordinate.longitude}');
          
          // Reverse geocode back to address
          final address = await geocoding.reverseGeocode(coordinate);
          print('Address: ${address?.formattedAddress}');
        }
      },
      child: const Text('Geocode Address'),
    );
  }
}
```

---

### 6️⃣ Using Utilities

```dart
import 'package:map_integration/map_integration.dart';

void coordinateExamples() {
  final sf = MapCoordinate(latitude: 37.7749, longitude: -122.4194);
  final la = MapCoordinate(latitude: 34.0522, longitude: -118.2437);

  // Calculate distance in meters
  final distance = CoordinateUtils.calculateDistance(sf, la);
  print('Distance: ${(distance / 1000).toStringAsFixed(2)} km');

  // Calculate bearing
  final bearing = CoordinateUtils.calculateBearing(sf, la);
  print('Bearing: ${bearing.toStringAsFixed(2)}°');

  // Find midpoint
  final midpoint = CoordinateUtils.calculateMidpoint(sf, la);
  print('Midpoint: ${midpoint.latitude}, ${midpoint.longitude}');

  // Calculate bounds for multiple points
  final bounds = CoordinateUtils.calculateBounds([sf, la]);
  print('Bounds: $bounds');
}
```

---

### 7️⃣ Using Location Picker

```dart
import 'package:map_integration/map_integration.dart';

class LocationPickerExample extends ConsumerWidget {
  const LocationPickerExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LocationPicker(
              initialLocation: const MapCoordinate(
                latitude: 37.7749,
                longitude: -122.4194,
              ),
              geocodingService: ref.read(geocodingServiceProvider),
              onLocationPicked: (location, address) {
                print('Picked: ${location.latitude}, ${location.longitude}');
                print('Address: ${address?.formattedAddress}');
                Navigator.pop(context);
              },
            ),
          ),
        );
      },
      child: const Text('Pick Location'),
    );
  }
}
```

---

### 8️⃣ Drawing Polylines

```dart
Future<void> drawRoute(GoogleMapController controller) async {
  final route = [
    MapCoordinate(latitude: 37.7749, longitude: -122.4194),
    MapCoordinate(latitude: 37.7849, longitude: -122.4094),
    MapCoordinate(latitude: 37.7949, longitude: -122.3994),
  ];

  await controller.addPolyline(
    MapPolylineData(
      id: 'route_1',
      points: route,
      color: Colors.blue,
      width: 5.0,
      geodesic: true,
    ),
  );

  // Fit camera to show entire route
  final bounds = CoordinateUtils.calculateBounds(route);
  await controller.fitBounds(bounds, padding: 50);
}
```

---

### 9️⃣ Applying Map Themes

```dart
Future<void> applyMapTheme(GoogleMapController controller) async {
  final style = MapStyleUtils.getStyleForTheme(MapTheme.dark);
  await controller.setMapStyle(style);
}
```

---

## 📁 Project Structure

After setup, your app should look like:

```
your_app/
├── lib/
│   ├── core/
│   │   └── map/
│   │       ├── map_providers.dart      # ← Create this
│   │       └── map_providers.g.dart    # ← Generated
│   ├── features/
│   │   └── map/
│   │       └── presentation/
│   │           └── pages/
│   │               └── map_screen.dart
│   └── main.dart
├── android/
│   └── app/
│       └── src/
│           └── main/
│               └── AndroidManifest.xml  # ← Add API key
├── ios/
│   ├── Runner/
│   │   ├── AppDelegate.swift           # ← Add API key
│   │   └── Info.plist                  # ← Add permissions
│   └── Podfile                          # ← Set iOS version
└── pubspec.yaml
```

---

## 🆘 Troubleshooting

### Map not showing on Android
- Ensure API key is correctly added to `AndroidManifest.xml`
- Check that Google Maps SDK for Android is enabled in Google Cloud Console
- Verify minimum SDK version is 21+

### Map not showing on iOS
- Ensure API key is correctly added to `AppDelegate.swift`
- Check that Google Maps SDK for iOS is enabled in Google Cloud Console
- Run `cd ios && pod install`
- Verify iOS deployment target is 12.0+

### Location services not working
- Add location permissions to platform-specific files
- Request permissions at runtime using `geolocator` package

### Geocoding not working
- Ensure Geocoding API is enabled in Google Cloud Console
- Check internet connectivity
- Verify coordinates are valid

---

**Setup complete!** 🎉 Now you can use map integration in your app.
