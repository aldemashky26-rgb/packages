import 'package:flutter_test/flutter_test.dart';
import '../../lib/storage/storage_exception.dart';

void main() {
  group('StorageException', () {
    test('should create with message', () {
      final exception = StorageException(message: 'Test error');

      expect(exception.message, 'Test error');
      expect(exception.originalError, isNull);
    });

    test('should create with message and original error', () {
      final originalError = Exception('Original error');
      final exception = StorageException(
        message: 'Test error',
        originalError: originalError,
      );

      expect(exception.message, 'Test error');
      expect(exception.originalError, originalError);
    });

    test('toString should return formatted string', () {
      final exception = StorageException(message: 'Test error');

      expect(exception.toString(), 'StorageException: Test error');
    });

    test('should implement Exception', () {
      final exception = StorageException(message: 'Test error');
      expect(exception, isA<Exception>());
    });
  });
}
