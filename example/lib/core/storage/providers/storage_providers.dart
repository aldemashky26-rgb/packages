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
