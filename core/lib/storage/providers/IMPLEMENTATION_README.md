# Storage Providers Setup

This folder is reserved for app-level storage providers. The `core` package does not include app-specific providers because they depend on:

- App-specific dependency injection (Riverpod)
- App-specific initialization (SharedPreferences.getInstance() is async)

## Setup at App Level

Create your storage providers in your app (e.g., `lib/core/storage/providers/storage_providers.dart`):

```dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:core/core.dart';

part 'storage_providers.g.dart';

/// Provider for SharedPreferences instance
/// Must be initialized before app starts (SharedPreferences.getInstance() is async)
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) {
  // This must be overridden at app level with actual SharedPreferences instance
  // Example: SharedPreferences.getInstance() should be called in main() before runApp()
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
}

/// Provider for FlutterSecureStorage instance
@Riverpod(keepAlive: true)
FlutterSecureStorage flutterSecureStorage(Ref ref) {
  return const FlutterSecureStorage();
}

/// Provider for SharedPreferencesStorageClient
@Riverpod(keepAlive: true)
SharedPreferencesStorageClient sharedPreferencesStorageClient(Ref ref) {
  final prefs = ref.read(sharedPreferencesProvider);
  return SharedPreferencesStorageClient(prefs);
}

/// Provider for SecureStorageClient
@Riverpod(keepAlive: true)
SecureStorageClient secureStorageClient(Ref ref) {
  final secureStorage = ref.read(flutterSecureStorageProvider);
  return SecureStorageClient(secureStorage);
}
```

## Initialization Example

```dart
// In your main.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize SharedPreferences before runApp
  final sharedPreferences = await SharedPreferences.getInstance();
  
  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
      ],
      child: MyApp(),
    ),
  );
}
```

## Usage Example

```dart
// In your widget or service
class MyService {
  final SharedPreferencesStorageClient _storage;
  
  MyService(this._storage);
  
  Future<void> saveUserSettings() async {
    await _storage.write(key: 'theme', value: 'dark');
    await _storage.write(key: 'notifications', value: true);
  }
  
  Future<String?> getTheme() async {
    return await _storage.read<String>(key: 'theme');
  }
}
```
