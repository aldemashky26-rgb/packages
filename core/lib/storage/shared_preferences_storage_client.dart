import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'storage_client.dart';
import 'storage_exception.dart';

/// 1. Shared Preferences Implementation
/// Good for: User settings, flags, non-sensitive simple data.
class SharedPreferencesStorageClient implements StorageClient {
  final SharedPreferences _prefs;

  SharedPreferencesStorageClient(this._prefs);

  @override
  Future<void> write<T>({required String key, required T value}) async {
    try {
      if (value is String) {
        await _prefs.setString(key, value);
      } else if (value is int) {
        await _prefs.setInt(key, value);
      } else if (value is bool) {
        await _prefs.setBool(key, value);
      } else if (value is double) {
        await _prefs.setDouble(key, value);
      } else if (value is List<String>) {
        await _prefs.setStringList(key, value);
      } else if (value is Map || value is List) {
        // Automatically handle complex objects as JSON
        await _prefs.setString(key, jsonEncode(value));
      } else {
        throw StorageException(
          message: "Type $T is not supported by SharedPreferences",
        );
      }
    } catch (e) {
      throw StorageException(
        message: "Failed to write to SharedPreferences",
        originalError: e,
      );
    }
  }

  @override
  T? read<T>({required String key}) {
    try {
      if (!_prefs.containsKey(key)) return null;

      final value = _prefs.get(key);

      // Handle JSON decoding for Maps/Lists if strictly requested
      if (T.toString().contains("Map") ||
          T.toString().contains("List<dynamic>")) {
        if (value is String) {
          try {
            return jsonDecode(value) as T;
          } catch (_) {
            // If it wasn't JSON, return raw string if types match, or null
            return value is T ? value as T? : null;
          }
        }
      }

      return value as T?;
    } catch (e) {
      throw StorageException(
        message: "Failed to read from SharedPreferences",
        originalError: e,
      );
    }
  }

  @override
  Future<void> delete({required String key}) async {
    await _prefs.remove(key);
  }

  @override
  Future<void> clear() async {
    await _prefs.clear();
  }

  @override
  Future<bool> contains({required String key}) async {
    return _prefs.containsKey(key);
  }
}
