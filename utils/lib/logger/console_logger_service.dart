import 'package:utils/logger/enums.dart';
import 'package:utils/logger/logger_exception.dart';
import 'package:utils/logger/logger_service.dart';

/// Concrete implementation of [LoggerService] using console output.
///
/// This implementation uses `print` statements to output log messages
/// to the console. It formats messages with timestamps and log levels.
class ConsoleLoggerService implements LoggerService {
  /// Whether to include timestamps in log messages.
  final bool includeTimestamp;

  /// Whether to include emoji icons for different log levels.
  final bool includeIcons;

  /// Creates a [ConsoleLoggerService] instance.
  ///
  /// [includeTimestamp] defaults to `true` to include timestamps.
  /// [includeIcons] defaults to `true` to include emoji icons.
  ConsoleLoggerService({
    this.includeTimestamp = true,
    this.includeIcons = true,
  });

  /// Gets the emoji icon for a log level.
  String _getIcon(LogLevel level) {
    if (!includeIcons) return '';
    return switch (level) {
      LogLevel.debug => '🐛',
      LogLevel.info => 'ℹ️',
      LogLevel.warning => '⚠️',
      LogLevel.error => '❌',
    };
  }

  /// Gets the formatted prefix for a log level.
  String _getPrefix(LogLevel level) {
    final icon = _getIcon(level);
    final levelName = level.name.toUpperCase().padRight(7);
    final timestamp = includeTimestamp ? DateTime.now().toIso8601String() : '';

    if (includeTimestamp && includeIcons) {
      return '[$timestamp] $icon $levelName';
    } else if (includeTimestamp) {
      return '[$timestamp] $levelName';
    } else if (includeIcons) {
      return '$icon $levelName';
    } else {
      return levelName;
    }
  }

  /// Formats the log message with error and stack trace if provided.
  String _formatMessage(
    LogLevel level,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    final prefix = _getPrefix(level);
    final buffer = StringBuffer('$prefix: $message');

    if (error != null) {
      buffer.writeln();
      buffer.write('Error: $error');
    }

    if (stackTrace != null) {
      buffer.writeln();
      buffer.write('Stack trace:');
      buffer.writeln(stackTrace);
    }

    return buffer.toString();
  }

  @override
  void debug(String message, {Object? error, StackTrace? stackTrace}) {
    try {
      final formatted = _formatMessage(
        LogLevel.debug,
        message,
        error: error,
        stackTrace: stackTrace,
      );
      print(formatted);
    } catch (e) {
      throw LoggerException(
        message: 'Failed to log debug message',
        logLevel: LogLevel.debug,
        originalError: e,
      );
    }
  }

  @override
  void info(String message, {Object? error, StackTrace? stackTrace}) {
    try {
      final formatted = _formatMessage(
        LogLevel.info,
        message,
        error: error,
        stackTrace: stackTrace,
      );
      print(formatted);
    } catch (e) {
      throw LoggerException(
        message: 'Failed to log info message',
        logLevel: LogLevel.info,
        originalError: e,
      );
    }
  }

  @override
  void warning(String message, {Object? error, StackTrace? stackTrace}) {
    try {
      final formatted = _formatMessage(
        LogLevel.warning,
        message,
        error: error,
        stackTrace: stackTrace,
      );
      print(formatted);
    } catch (e) {
      throw LoggerException(
        message: 'Failed to log warning message',
        logLevel: LogLevel.warning,
        originalError: e,
      );
    }
  }

  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) {
    try {
      final formatted = _formatMessage(
        LogLevel.error,
        message,
        error: error,
        stackTrace: stackTrace,
      );
      print(formatted);
    } catch (e) {
      throw LoggerException(
        message: 'Failed to log error message',
        logLevel: LogLevel.error,
        originalError: e,
      );
    }
  }

  @override
  void log(
    LogLevel level,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    try {
      final formatted = _formatMessage(
        level,
        message,
        error: error,
        stackTrace: stackTrace,
      );
      print(formatted);
    } catch (e) {
      throw LoggerException(
        message: 'Failed to log message',
        logLevel: level,
        originalError: e,
      );
    }
  }
}
