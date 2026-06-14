class StorageException implements Exception {
  final String message;
  final dynamic originalError;

  StorageException({required this.message, this.originalError});

  @override
  String toString() => 'StorageException: $message';
}

