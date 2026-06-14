import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:core/core.dart';

part 'storage_providers.g.dart';

/// Provider for SharedPreferences instance
@Riverpod(keepAlive: true)
Future<SharedPreferences> sharedPreferences(Ref ref) async {
  return await SharedPreferences.getInstance();
}

/// Provider for FlutterSecureStorage instance
@Riverpod(keepAlive: true)
FlutterSecureStorage flutterSecureStorage(Ref ref) {
  return const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );
}

/// Provider for SharedPreferences storage client
@riverpod
Future<StorageClient> sharedPreferencesStorageClient(
  Ref ref,
) async {
  final prefs = await ref.watch(sharedPreferencesProvider.future);
  return SharedPreferencesStorageClient(prefs);
}

/// Provider for secure storage client
@riverpod
StorageClient secureStorageClient(Ref ref) {
  final secureStorage = ref.watch(flutterSecureStorageProvider);
  return SecureStorageClient(secureStorage);
}
