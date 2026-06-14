# Utils Package - Setup Guide

The `utils` package provides **utility services** (permissions, etc.) but **no Riverpod providers**. You must create providers in your app to wire dependencies.

## 📦 Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Utils package
  utils:
    path: ../packages/utils
  
  # Required peer dependencies
  permission_handler: ^12.0.1
  flutter_image_compress: ^2.4.0
  image: ^4.7.2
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

### 🔒 Permissions
- `PermissionService` interface
- `PermissionHandlerService` implementation
- Permission status checking and requesting
- Settings navigation for permanently denied permissions

### 🖼️ Image Processing
- `ImageProcessor` interface
- `FlutterImageProcessor` implementation
- Image compression with quality control
- Image resizing (width, height, or both)
- Image cropping with region selection
- File saving with automatic directory creation
- Format preservation (PNG/JPEG)

---

## 🚀 Setup Instructions

### 1. Android Setup

Add permissions to `android/app/src/main/AndroidManifest.xml`:

```xml
<manifest>
  <!-- Camera -->
  <uses-permission android:name="android.permission.CAMERA" />
  
  <!-- Location -->
  <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
  <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
  
  <!-- Storage -->
  <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
  <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
  
  <!-- Microphone -->
  <uses-permission android:name="android.permission.RECORD_AUDIO" />
  
  <!-- Contacts -->
  <uses-permission android:name="android.permission.READ_CONTACTS" />
  
  <!-- Notifications -->
  <uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
</manifest>
```

### 2. iOS Setup

Add permissions to `ios/Runner/Info.plist`:

```xml
<dict>
  <!-- Camera -->
  <key>NSCameraUsageDescription</key>
  <string>We need access to your camera to take photos</string>
  
  <!-- Location -->
  <key>NSLocationWhenInUseUsageDescription</key>
  <string>We need access to your location to show nearby places</string>
  <key>NSLocationAlwaysUsageDescription</key>
  <string>We need access to your location to show nearby places</string>
  
  <!-- Photo Library -->
  <key>NSPhotoLibraryUsageDescription</key>
  <string>We need access to your photos to select images</string>
  
  <!-- Microphone -->
  <key>NSMicrophoneUsageDescription</key>
  <string>We need access to your microphone to record audio</string>
  
  <!-- Contacts -->
  <key>NSContactsUsageDescription</key>
  <string>We need access to your contacts to share content</string>
</dict>
```

### 3. Create Providers

**[Read Provider Setup Guide →](./lib/permissions/providers/IMPLEMENTATION_README.md)**

---

## 📖 Usage Examples

### Basic Permission Request

```dart
final permissionService = PermissionHandlerService();

// Request camera permission
final status = await permissionService.request(PermissionType.camera);

if (status == PermissionStatus.granted) {
  // Permission granted, use camera
} else if (status == PermissionStatus.permanentlyDenied) {
  // Open settings
  await permissionService.openSettings();
}
```

### Check Permission Status

```dart
// Check without requesting
final status = await permissionService.check(PermissionType.location);

// Quick check if granted
final isGranted = await permissionService.isGranted(PermissionType.camera);

// Check if permanently denied
final isPermanentlyDenied = await permissionService.isPermanentlyDenied(
  PermissionType.microphone,
);
```

### Complete Example with Error Handling

```dart
try {
  final status = await permissionService.request(PermissionType.camera);
  
  switch (status) {
    case PermissionStatus.granted:
      // Use camera
      break;
    case PermissionStatus.denied:
      // Show explanation dialog
      break;
    case PermissionStatus.permanentlyDenied:
      // Open settings
      await permissionService.openSettings();
      break;
    case PermissionStatus.restricted:
      // Handle restricted (iOS only)
      break;
    case PermissionStatus.limited:
      // Handle limited (iOS 14+)
      break;
    case PermissionStatus.provisional:
      // Handle provisional (iOS 13+)
      break;
  }
} on PermissionException catch (e) {
  // Handle permission error
  print('Permission error: ${e.message}');
}
```

### Image Processing

#### Basic Image Compression

```dart
import 'package:utils/utils.dart';
import 'dart:typed_data';

final imageProcessor = FlutterImageProcessor();

// Compress image with default quality (80)
final compressedImage = await imageProcessor.compress(imageBytes);

// Compress with custom quality (0-100)
final highQualityImage = await imageProcessor.compress(
  imageBytes,
  quality: 95,
);
```

#### Image Resizing

```dart
// Resize to specific dimensions
final resizedImage = await imageProcessor.resize(
  imageBytes,
  width: 800,
  height: 600,
);

// Resize only width (maintains aspect ratio)
final widthResized = await imageProcessor.resize(
  imageBytes,
  width: 800,
);

// Resize only height (maintains aspect ratio)
final heightResized = await imageProcessor.resize(
  imageBytes,
  height: 600,
);
```

#### Image Cropping

```dart
import 'dart:ui';

// Define crop region (left, top, width, height)
final cropRegion = Rect.fromLTWH(100, 50, 400, 300);

final croppedImage = await imageProcessor.crop(imageBytes, cropRegion);
```

#### Save Image to File

```dart
// Save image to file (creates directory if needed)
final savedPath = await imageProcessor.saveToFile(
  imageBytes,
  '/path/to/save/image.png',
);

print('Image saved to: $savedPath');
```

#### Complete Example with Error Handling

```dart
import 'package:utils/utils.dart';
import 'dart:typed_data';
import 'dart:ui';

final imageProcessor = FlutterImageProcessor();

try {
  // Load image bytes (from file, network, etc.)
  final imageBytes = await loadImageBytes();
  
  // Compress the image
  final compressed = await imageProcessor.compress(
    imageBytes,
    quality: 70,
  );
  
  // Resize if needed
  final resized = await imageProcessor.resize(
    compressed,
    width: 800,
    height: 600,
  );
  
  // Crop a specific region
  final cropRegion = Rect.fromLTWH(100, 100, 400, 400);
  final cropped = await imageProcessor.crop(resized, cropRegion);
  
  // Save the processed image
  final savedPath = await imageProcessor.saveToFile(
    cropped,
    '/storage/images/processed_image.png',
  );
  
  print('Image processed and saved to: $savedPath');
} on ImageException catch (e) {
  print('Image processing error: ${e.message}');
  if (e.originalError != null) {
    print('Original error: ${e.originalError}');
  }
}
```

---

## 🔗 Related Documentation

- [Permission Handler Package](https://pub.dev/packages/permission_handler)
- [Flutter Image Compress Package](https://pub.dev/packages/flutter_image_compress)
- [Image Package](https://pub.dev/packages/image)
- [Provider Setup Guide](./lib/permissions/providers/IMPLEMENTATION_README.md)

