/// Exception thrown when image processing operations fail.
class ImageException implements Exception {
  final String message;
  final dynamic originalError;

  ImageException({required this.message, this.originalError});

  @override
  String toString() {
    if (originalError != null) {
      return 'ImageException: $message\nOriginal error: $originalError';
    }
    return 'ImageException: $message';
  }
}
