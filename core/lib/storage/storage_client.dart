import 'dart:async';

abstract class StorageClient {
  /// Saves a value to storage.
  /// [T] supported types: String, int, double, bool, List<String>, Map<String, dynamic>.
  /// For Maps, the implementation should handle JSON encoding automatically.
  Future<void> write<T>({required String key, required T value});

  /// Reads a value from storage.
  /// [T] is the expected return type.
  FutureOr<T?> read<T>({required String key});

  /// Removes a specific key.
  Future<void> delete({required String key});

  /// Clears all data in this storage bucket.
  Future<void> clear();

  /// Checks if a key exists.
  Future<bool> contains({required String key});
}
