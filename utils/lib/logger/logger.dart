import 'package:utils/logger/console_logger_service.dart';
import 'package:utils/logger/enums.dart';
import 'package:utils/logger/logger_service.dart';

/// Global logger instance for easy access without creating instances.
///
/// This class provides static methods to log messages using a singleton
/// [LoggerService] instance. The default implementation is [ConsoleLoggerService].
///
/// Example usage:
/// ```dart
/// import 'package:utils/utils.dart';
///
/// Logger.debug('Debug message');
/// Logger.info('Info message');
/// Logger.warning('Warning message');
/// Logger.error('Error message', error: exception);
/// ```
class Logger {
  Logger._(); // Private constructor to prevent instantiation

  static LoggerService? _instance;

  /// Gets or creates the logger instance.
  ///
  /// If no instance is set, creates a default [ConsoleLoggerService].
  /// You can set a custom instance using [setInstance].
  ///
  /// This getter is public for testing purposes.
  static LoggerService get logger {
    _instance ??= ConsoleLoggerService();
    return _instance!;
  }

  /// Sets a custom logger instance.
  ///
  /// This allows you to replace the default logger with a custom implementation.
  ///
  /// Example:
  /// ```dart
  /// Logger.setInstance(MyCustomLoggerService());
  /// ```
  static void setInstance(LoggerService logger) {
    _instance = logger;
  }

  /// Resets the logger instance to the default.
  ///
  /// This is useful for testing or when you want to restore the default logger.
  static void reset() {
    _instance = null;
  }

  /// Logs a debug message.
  ///
  /// Use for detailed information that is typically only useful for debugging.
  ///
  /// Example:
  /// ```dart
  /// Logger.debug('User ID: $userId');
  /// ```
  static void debug(String message, {Object? error, StackTrace? stackTrace}) {
    logger.debug(message, error: error, stackTrace: stackTrace);
  }

  /// Logs an info message.
  ///
  /// Use for general informational messages about application flow.
  ///
  /// Example:
  /// ```dart
  /// Logger.info('Application started');
  /// ```
  static void info(String message, {Object? error, StackTrace? stackTrace}) {
    logger.info(message, error: error, stackTrace: stackTrace);
  }

  /// Logs a warning message.
  ///
  /// Use for warning messages that may indicate potential issues.
  ///
  /// Example:
  /// ```dart
  /// Logger.warning('API rate limit approaching');
  /// ```
  static void warning(String message, {Object? error, StackTrace? stackTrace}) {
    logger.warning(message, error: error, stackTrace: stackTrace);
  }

  /// Logs an error message.
  ///
  /// Use for error messages indicating failures or exceptions.
  ///
  /// Example:
  /// ```dart
  /// try {
  ///   // some code
  /// } catch (e, stackTrace) {
  ///   Logger.error('Operation failed', error: e, stackTrace: stackTrace);
  /// }
  /// ```
  static void error(String message, {Object? error, StackTrace? stackTrace}) {
    logger.error(message, error: error, stackTrace: stackTrace);
  }

  /// Logs a message at the specified level.
  ///
  /// This is a generic method that allows logging at any level.
  ///
  /// Example:
  /// ```dart
  /// Logger.log(LogLevel.info, 'Custom log message');
  /// ```
  static void log(
    LogLevel level,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    logger.log(level, message, error: error, stackTrace: stackTrace);
  }
}
