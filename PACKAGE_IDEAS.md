# Utility Package Ideas

Examples of utility packages you can implement following the same clean architecture pattern as `core` and `network`.

---

---

## 📱 **device** Package

**Purpose:** Device information, platform detection, and device capabilities.

**Key Components:**
```dart
// Interfaces
abstract class DeviceInfoService {
  Future<DeviceInfo> getDeviceInfo();
  String getPlatform();
  String getPlatformVersion();
  String getDeviceModel();
  String getDeviceId();
}

abstract class DeviceCapabilities {
  bool hasCamera();
  bool hasBiometrics();
  ScreenInfo getScreenInfo();
}

// Data models
class DeviceInfo {
  final String platform;
  final String version;
  final String model;
  final String deviceId;
  final ScreenInfo screen;
}

class ScreenInfo {
  final double width;
  final double height;
  final double pixelRatio;
  final bool isTablet;
}
```

**Usage:**
```dart
final deviceInfo = await deviceInfoService.getDeviceInfo();
print('Platform: ${deviceInfo.platform}');
print('Is tablet: ${deviceInfo.screen.isTablet}');

if (deviceCapabilities.hasBiometrics()) {
  // Show biometric auth option
}
```

---

## 🗂️ **file** Package

**Purpose:** File operations, file picker, and file management.

**Key Components:**
```dart
// Interfaces
abstract class FileService {
  Future<File> saveFile(Uint8List data, String fileName);
  Future<Uint8List?> readFile(String path);
  Future<bool> deleteFile(String path);
  Future<bool> fileExists(String path);
  Future<List<File>> listFiles(String directory);
}

abstract class FilePickerService {
  Future<File?> pickFile({List<String>? allowedExtensions});
  Future<List<File>> pickMultipleFiles();
  Future<File?> pickImage();
  Future<File?> pickVideo();
}

// Built-in implementations
class LocalFileService implements FileService { }
class CloudFileService implements FileService { } // For cloud storage
```

**Usage:**
```dart
final fileService = LocalFileService();
final file = await fileService.saveFile(imageBytes, 'avatar.jpg');

final picker = FilePickerService();
final selectedFile = await picker.pickImage();
if (selectedFile != null) {
  final data = await fileService.readFile(selectedFile.path);
}
```

---

## 🔄 **cache** Package

**Purpose:** Generic caching with TTL, memory, and disk storage.

**Key Components:**
```dart
// Interfaces
abstract class CacheService<T> {
  Future<T?> get(String key);
  Future<void> put(String key, T value, {Duration? ttl});
  Future<void> delete(String key);
  Future<void> clear();
  Future<bool> contains(String key);
}

abstract class CacheStrategy {
  CacheStrategy getStrategy();
}

// Built-in implementations
class MemoryCache<T> implements CacheService<T> { }
class DiskCache<T> implements CacheService<T> { }
class HybridCache<T> implements CacheService<T> { } // Memory + Disk

// Cache with TTL
class TTLCache<T> implements CacheService<T> {
  final Duration defaultTTL;
}
```

**Usage:**
```dart
final cache = HybridCache<User>(
  memoryCache: MemoryCache(),
  diskCache: DiskCache(),
);

await cache.put('user_123', user, ttl: Duration(hours: 1));
final cachedUser = await cache.get('user_123');
```

---


---

## 🏗️ Implementation Pattern

All packages should follow this structure:

```
packages/
└── {package_name}/
    ├── lib/
    │   ├── {package_name}.dart          # Main export
    │   ├── interfaces/                   # Abstract interfaces. optional. don't use in small packages
    │   ├── implementations/             # Concrete implementations
    │   ├── models/                       # Data models
    │   └── utils/                        # Utilities
    ├── test/
    ├── pubspec.yaml
    ├── README.md
    └── SETUP.md                          # App-level provider setup guide
```

**Key Principles:**
- ✅ Framework-agnostic (no Riverpod in package)
- ✅ Interface-based design
- ✅ App-level providers (use Mason brick)
- ✅ Comprehensive tests
- ✅ Clear documentation

---

