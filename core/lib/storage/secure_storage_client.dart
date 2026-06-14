import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'storage_client.dart';
import 'storage_exception.dart';

/// 2. Secure Storage Implementation
/// Good for: Auth Tokens, API Keys, Passwords.
class SecureStorageClient implements StorageClient {
  final FlutterSecureStorage _secureStorage;

  SecureStorageClient(this._secureStorage);

  @override
  Future<void> write<T>({required String key, required T value}) async {
    try {
      String stringValue;

      if (value is String) {
        stringValue = value;
      } else if (value is int || value is double || value is bool) {
        stringValue = value.toString();
      } else if (value is Map || value is List) {
        stringValue = jsonEncode(value);
      } else {
        throw StorageException(
          message: "Type $T not supported for Secure Storage",
        );
      }

      await _secureStorage.write(key: key, value: stringValue);
    } catch (e) {
      throw StorageException(message: "Secure write failed", originalError: e);
    }
  }

  @override
  Future<T?> read<T>({required String key}) async {
    try {
      final value = await _secureStorage.read(key: key);
      if (value == null) return null;

      if (T == String) {
        return value as T;
      } else if (T == int) {
        return int.tryParse(value) as T?;
      } else if (T == double) {
        return double.tryParse(value) as T?;
      } else if (T == bool) {
        return (value.toLowerCase() == 'true') as T?;
      } else if (T.toString().contains("Map") ||
          T.toString().contains("List")) {
        return jsonDecode(value) as T;
      }

      return value as T;
    } catch (e) {
      throw StorageException(message: "Secure read failed", originalError: e);
    }
  }

  @override
  Future<void> delete({required String key}) async {
    await _secureStorage.delete(key: key);
  }

  @override
  Future<void> clear() async {
    await _secureStorage.deleteAll();
  }

  @override
  Future<bool> contains({required String key}) async {
    final value = await _secureStorage.read(key: key);
    return value != null;
  }
}
