/// Exception thrown when skeleton loader operations fail.
class SkeletonException implements Exception {
  final String message;
  final dynamic originalError;

  SkeletonException({required this.message, this.originalError});

  @override
  String toString() {
    if (originalError != null) {
      return 'SkeletonException: $message\nOriginal error: $originalError';
    }
    return 'SkeletonException: $message';
  }
}
