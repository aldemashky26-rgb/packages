import 'package:utils/logger/enums.dart';

/// Exception thrown when logger operations fail.
class LoggerException implements Exception {
  final String message;
  final LogLevel? logLevel;
  final dynamic originalError;

  LoggerException({required this.message, this.logLevel, this.originalError});
  @override
  String toString() {
    final levelStr = logLevel != null ? ' (${logLevel!.name})' : '';
    if (originalError != null) {
      return 'LoggerException: $message$levelStr\nOriginal error: $originalError';
    }
    return 'LoggerException: $message$levelStr';
  }
}
