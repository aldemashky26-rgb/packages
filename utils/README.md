# Utils Package

A collection of utility packages for Flutter applications, following clean architecture principles.

## Features

### 🔒 Permissions

Permission request handling and status checking with a clean, framework-agnostic interface.

### 🖼️ Image Processing

Image compression, resizing, cropping, and file operations with format preservation and automatic error handling.

## Getting started

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  utils:
    path: ../packages/utils
```

## Usage

### Permissions

```dart
import 'package:utils/utils.dart';

final permissionService = PermissionHandlerService();

// Check permission status
final status = await permissionService.check(PermissionType.camera);

// Request permission
final requestStatus = await permissionService.request(PermissionType.camera);

if (requestStatus == PermissionStatus.granted) {
  // Use camera
} else if (requestStatus == PermissionStatus.permanentlyDenied) {
  // Open app settings
  await permissionService.openSettings();
}

// Check if permission is granted
final isGranted = await permissionService.isGranted(PermissionType.location);

// Check if permission is permanently denied
final isPermanentlyDenied = await permissionService.isPermanentlyDenied(PermissionType.storage);
```

### Image Processing

```dart
import 'package:utils/utils.dart';
import 'dart:typed_data';
import 'dart:ui';

final imageProcessor = FlutterImageProcessor();

// Compress image
final compressed = await imageProcessor.compress(
  imageBytes,
  quality: 80, // Optional, defaults to 80
);

// Resize image
final resized = await imageProcessor.resize(
  imageBytes,
  width: 800,
  height: 600,
);

// Crop image
final cropRegion = Rect.fromLTWH(100, 100, 400, 400);
final cropped = await imageProcessor.crop(imageBytes, cropRegion);

// Save to file
final savedPath = await imageProcessor.saveToFile(
  imageBytes,
  '/path/to/save/image.png',
);
```

## Available Permission Types

- `PermissionType.camera` - Camera access
- `PermissionType.location` - Location access
- `PermissionType.storage` - Storage access
- `PermissionType.microphone` - Microphone access
- `PermissionType.contacts` - Contacts access
- `PermissionType.notifications` - Notifications

## Permission Status

- `PermissionStatus.granted` - Permission is granted
- `PermissionStatus.denied` - Permission is denied
- `PermissionStatus.permanentlyDenied` - Permission is permanently denied (user must enable in settings)
- `PermissionStatus.restricted` - Permission is restricted (iOS only)
- `PermissionStatus.limited` - Permission is limited (iOS 14+)
- `PermissionStatus.provisional` - Permission is provisional (iOS 13+)

## Image Processing Features

- **Compression**: Reduce image file size with quality control (0-100)
- **Resizing**: Resize images to specific dimensions or maintain aspect ratio
- **Cropping**: Crop images to specific regions using `Rect`
- **File Operations**: Save images to files with automatic directory creation
- **Format Preservation**: Automatically preserves PNG/JPEG format
- **Error Handling**: Comprehensive error handling with `ImageException`

## Additional information

This package follows the same clean architecture pattern as other packages in this monorepo:
- Framework-agnostic design
- Interface-based architecture
- App-level provider setup (use Mason brick)
- Comprehensive test coverage

**[Read Setup Guide →](./SETUP.md)**

