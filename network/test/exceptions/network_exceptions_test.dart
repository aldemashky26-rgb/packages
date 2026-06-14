import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';

void main() {
  group('NetworkException', () {
    test('should create with message, statusCode, and error', () {
      final exception = NetworkException(
        message: 'Test error',
        statusCode: 400,
        error: {'key': 'value'},
      );

      expect(exception.message, 'Test error');
      expect(exception.statusCode, 400);
      expect(exception.error, {'key': 'value'});
    });

    test('toString should return formatted string', () {
      final exception = NetworkException(
        message: 'Test error',
        statusCode: 400,
      );

      expect(
        exception.toString(),
        'NetworkException(message: Test error, statusCode: 400)',
      );
    });
  });

  group('NoInternetException', () {
    test('should have correct default message', () {
      final exception = NoInternetException();
      expect(exception.message, 'No Internet Connection');
      expect(exception.statusCode, isNull);
    });
  });

  group('UnauthenticatedException', () {
    test('should have correct message and status code', () {
      final exception = UnauthenticatedException();
      expect(exception.message, 'User is unauthenticated');
      expect(exception.statusCode, 401);
    });
  });

  group('ServerException', () {
    test('should use default message when not provided', () {
      final exception = ServerException(code: 500);
      expect(exception.message, 'Server Error');
      expect(exception.statusCode, 500);
    });

    test('should use custom message when provided', () {
      final exception = ServerException(
        message: 'Custom server error',
        code: 503,
      );
      expect(exception.message, 'Custom server error');
      expect(exception.statusCode, 503);
    });
  });

  group('ParsingException', () {
    test('should use default message when not provided', () {
      final exception = ParsingException();
      expect(exception.message, 'Failed to parse response');
    });

    test('should use custom message when provided', () {
      final exception = ParsingException(message: 'Custom parsing error');
      expect(exception.message, 'Custom parsing error');
    });
  });

  group('TimeoutException', () {
    test('should use default message when not provided', () {
      final exception = TimeoutException();
      expect(exception.message, 'Connection timed out');
    });

    test('should use custom message when provided', () {
      final exception = TimeoutException(message: 'Custom timeout');
      expect(exception.message, 'Custom timeout');
    });
  });

  group('UnknownException', () {
    test('should use default message when not provided', () {
      final exception = UnknownException();
      expect(exception.message, 'Unknown Error');
    });

    test('should use custom message and error when provided', () {
      final error = Exception('Original error');
      final exception = UnknownException(
        message: 'Custom unknown error',
        error: error,
      );
      expect(exception.message, 'Custom unknown error');
      expect(exception.error, error);
    });
  });

  group('ValidationException', () {
    test('should create with field errors', () {
      final fieldErrors = <String, List<String>>{
        'email': ['Invalid email format'],
        'password': ['Password too short', 'Password must contain numbers'],
      };

      final exception = ValidationException(fieldErrors: fieldErrors);

      expect(exception.fieldErrors, fieldErrors);
      expect(exception.message, 'Validation failed');
      expect(exception.statusCode, 422);
    });

    test('should use custom message and status code', () {
      final fieldErrors = {'field': ['Error']};
      final exception = ValidationException(
        fieldErrors: fieldErrors,
        message: 'Custom validation error',
        statusCode: 400,
      );

      expect(exception.message, 'Custom validation error');
      expect(exception.statusCode, 400);
    });

    test('getFieldError should return first error for field', () {
      final fieldErrors = {
        'email': ['Invalid email format', 'Email already exists'],
      };
      final exception = ValidationException(fieldErrors: fieldErrors);

      expect(exception.getFieldError('email'), 'Invalid email format');
      expect(exception.getFieldError('nonexistent'), isNull);
    });

    test('hasFieldError should return true if field has errors', () {
      final fieldErrors = <String, List<String>>{
        'email': ['Invalid email format'],
        'password': [],
      };
      final exception = ValidationException(fieldErrors: fieldErrors);

      expect(exception.hasFieldError('email'), isTrue);
      expect(exception.hasFieldError('password'), isFalse);
      expect(exception.hasFieldError('nonexistent'), isFalse);
    });
  });
}
