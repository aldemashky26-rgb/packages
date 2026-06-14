import 'package:utils/logger/enums.dart';

/// Core contract for logging functionality.
/// Any feature requiring logging should depend on this interface.
abstract class LoggerService {
  /// Logs a debug message.
  ///
  /// Use for detailed information that is typically only useful for debugging.
  void debug(String message, {Object? error, StackTrace? stackTrace});

  /// Logs an info message.
  ///
  /// Use for general informational messages about application flow.
  void info(String message, {Object? error, StackTrace? stackTrace});

  /// Logs a warning message.
  ///
  /// Use for warning messages that may indicate potential issues.
  void warning(String message, {Object? error, StackTrace? stackTrace});

  /// Logs an error message.
  ///
  /// Use for error messages indicating failures or exceptions.
  void error(String message, {Object? error, StackTrace? stackTrace});

  /// Logs a message at the specified level.
  ///
  /// This is a generic method that allows logging at any level.
  void log(
    LogLevel level,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  });
}
