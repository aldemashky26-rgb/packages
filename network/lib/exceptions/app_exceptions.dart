/// A unified exception class for the entire app.
abstract class AppException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic error;

  AppException({required this.message, this.statusCode, this.error});

  @override
  String toString() =>
      'AppException(message: $message, statusCode: $statusCode)';
}

/// Backward-compatible concrete base exception for all network package errors.
class NetworkException extends AppException {
  NetworkException({required super.message, super.statusCode, super.error});
}

class NoInternetException extends NetworkException {
  NoInternetException() : super(message: 'No Internet Connection');
}

class UnauthenticatedException extends NetworkException {
  UnauthenticatedException()
    : super(message: 'User is unauthenticated', statusCode: 401);
}

class ServerException extends NetworkException {
  ServerException({String? message, int? code})
    : super(message: message ?? 'Server Error', statusCode: code);
}

class ParsingException extends NetworkException {
  ParsingException({String? message})
    : super(message: message ?? 'Failed to parse response');
}

class TimeoutException extends NetworkException {
  TimeoutException({String? message})
    : super(message: message ?? 'Connection timed out');
}

class UnknownException extends NetworkException {
  UnknownException({String? message, dynamic error})
    : super(message: message ?? 'Unknown Error', error: error);
}

/// Exception for validation errors from the API.
class ValidationException extends NetworkException {
  ValidationException({
    required this.fieldErrors,
    String? message,
    int? statusCode,
  }) : super(
         message: message ?? 'Validation failed',
         statusCode: statusCode ?? 422,
         error: fieldErrors,
       );

  final Map<String, List<String>> fieldErrors;

  /// Get the first error message for a specific field.
  String? getFieldError(String fieldName) =>
      fieldErrors[fieldName]?.isNotEmpty == true
      ? fieldErrors[fieldName]!.first
      : null;

  /// Check if a specific field has errors.
  bool hasFieldError(String fieldName) =>
      fieldErrors.containsKey(fieldName) &&
      fieldErrors[fieldName]?.isNotEmpty == true;
}
