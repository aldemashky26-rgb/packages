# Map Providers Setup

This folder is reserved for app-level map providers. The `map_integration` package does not include app-specific providers because they depend on:

- App-specific dependency injection (Riverpod)
- API keys and configuration
- App-specific map initialization

## Setup at App Level

Create your map providers in your app (e.g., `lib/core/providers/map_providers.dart`):

```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:map_integration/map_integration.dart';

part 'map_providers.g.dart';

/// Provider for geocoding service
@Riverpod(keepAlive: true)
GeocodingService geocodingService(GeocodingServiceRef ref) {
  return GeocodingServiceImpl();
}

/// Provider for map controller
@riverpod
GoogleMapController googleMapController(GoogleMapControllerRef ref) {
  final controller = GoogleMapController();
  ref.onDispose(() => controller.dispose());
  return controller;
}
```

## Android Configuration

Add your Google Maps API key to `android/app/src/main/AndroidManifest.xml`:

```xml
<manifest>
    <application>
        <meta-data
            android:name="com.google.android.geo.API_KEY"
            android:value="YOUR_API_KEY_HERE"/>
    </application>
</manifest>
```

## iOS Configuration

Add your Google Maps API key to `ios/Runner/AppDelegate.swift`:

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
    GMSServices.provideAPIKey("YOUR_API_KEY_HERE")
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

## Usage Example

```dart
// In your widget
final geocodingService = ref.watch(geocodingServiceProvider);
final mapController = ref.watch(googleMapControllerProvider);

// Geocode an address
final coordinate = await geocodingService.geocodeAddress('1600 Amphitheatre Parkway');

// Move camera to location
if (coordinate != null) {
  await mapController.animateCamera(
    MapCameraPosition(target: coordinate, zoom: 15),
  );
}
```
