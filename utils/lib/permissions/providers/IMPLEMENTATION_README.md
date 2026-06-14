# Permissions Providers Setup

This folder is reserved for app-level permission providers. The `utils` package does not include app-specific providers because they depend on:

- App-specific dependency injection (Riverpod)
- App-specific configuration

## Setup at App Level

Create your permission providers in your app (e.g., `lib/core/providers/permission_providers.dart`):

```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils/utils.dart';

part 'permission_providers.g.dart';

/// Provider for PermissionService
/// Uses PermissionHandlerService as the default implementation
@Riverpod(keepAlive: true)
PermissionService permissionService(Ref ref) {
  return PermissionHandlerService();
}
```

## Usage Example

```dart
// In your widget or service
class CameraService {
  final PermissionService _permissionService;
  
  CameraService(this._permissionService);
  
  Future<bool> requestCameraPermission() async {
    final status = await _permissionService.request(PermissionType.camera);
    
    if (status == PermissionStatus.granted) {
      // Use camera
      return true;
    } else if (status == PermissionStatus.permanentlyDenied) {
      // Open settings
      await _permissionService.openSettings();
      return false;
    }
    
    return false;
  }
  
  Future<bool> checkCameraPermission() async {
    return await _permissionService.isGranted(PermissionType.camera);
  }
}
```

## Widget Usage Example

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:utils/utils.dart';

class CameraButton extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final permissionService = ref.read(permissionServiceProvider);
    
    return ElevatedButton(
      onPressed: () async {
        final status = await permissionService.request(PermissionType.camera);
        if (status == PermissionStatus.granted) {
          // Open camera
        }
      },
      child: Text('Open Camera'),
    );
  }
}
```

