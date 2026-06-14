import 'package:flutter_test/flutter_test.dart';
import 'package:utils/logger/console_logger_service.dart';
import 'package:utils/logger/enums.dart';
import 'package:utils/logger/logger.dart';
import 'package:utils/logger/logger_service.dart';

void main() {
  group('Logger (Static)', () {
    tearDown(() {
      // Reset to default instance after each test
      Logger.reset();
    });

    group('default instance', () {
      test('should use ConsoleLoggerService by default', () {
        Logger.reset();
        expect(Logger.logger, isA<ConsoleLoggerService>());
      });

      test('should create instance lazily', () {
        Logger.reset();
        // First access creates the instance
        final first = Logger.logger;
        final second = Logger.logger;
        expect(first, same(second)); // Same instance (singleton)
      });
    });

    group('setInstance', () {
      test('should set custom logger instance', () {
        final customLogger = ConsoleLoggerService(
          includeTimestamp: false,
          includeIcons: false,
        );
        Logger.setInstance(customLogger);
        expect(Logger.logger, same(customLogger));
      });

      test('should replace existing instance', () {
        final firstLogger = ConsoleLoggerService();
        final secondLogger = ConsoleLoggerService();

        Logger.setInstance(firstLogger);
        expect(Logger.logger, same(firstLogger));

        Logger.setInstance(secondLogger);
        expect(Logger.logger, same(secondLogger));
        expect(Logger.logger, isNot(same(firstLogger)));
      });
    });

    group('reset', () {
      test('should reset to default instance', () {
        final customLogger = ConsoleLoggerService();
        Logger.setInstance(customLogger);
        expect(Logger.logger, same(customLogger));

        Logger.reset();
        expect(Logger.logger, isA<ConsoleLoggerService>());
        expect(Logger.logger, isNot(same(customLogger)));
      });
    });

    group('static methods', () {
      test('debug should call logger instance', () {
        final mockLogger = _MockLoggerService();
        Logger.setInstance(mockLogger);

        Logger.debug('Test message');

        expect(mockLogger.debugCalls, 1);
        expect(mockLogger.lastDebugMessage, 'Test message');
      });

      test('info should call logger instance', () {
        final mockLogger = _MockLoggerService();
        Logger.setInstance(mockLogger);

        Logger.info('Test message');

        expect(mockLogger.infoCalls, 1);
        expect(mockLogger.lastInfoMessage, 'Test message');
      });

      test('warning should call logger instance', () {
        final mockLogger = _MockLoggerService();
        Logger.setInstance(mockLogger);

        Logger.warning('Test message');

        expect(mockLogger.warningCalls, 1);
        expect(mockLogger.lastWarningMessage, 'Test message');
      });

      test('error should call logger instance', () {
        final mockLogger = _MockLoggerService();
        Logger.setInstance(mockLogger);

        final error = Exception('Test error');
        Logger.error('Test message', error: error);

        expect(mockLogger.errorCalls, 1);
        expect(mockLogger.lastErrorMessage, 'Test message');
        expect(mockLogger.lastError, error);
      });

      test('log should call logger instance', () {
        final mockLogger = _MockLoggerService();
        Logger.setInstance(mockLogger);

        Logger.log(LogLevel.info, 'Test message');

        expect(mockLogger.logCalls, 1);
        expect(mockLogger.lastLogLevel, LogLevel.info);
        expect(mockLogger.lastLogMessage, 'Test message');
      });

      test('should pass error and stackTrace correctly', () {
        final mockLogger = _MockLoggerService();
        Logger.setInstance(mockLogger);

        final error = Exception('Test error');
        final stackTrace = StackTrace.current;

        Logger.error('Test message', error: error, stackTrace: stackTrace);

        expect(mockLogger.lastError, error);
        expect(mockLogger.lastStackTrace, stackTrace);
      });
    });

    group('usage examples', () {
      test('should work with default logger', () {
        Logger.reset();
        expect(() => Logger.debug('Debug message'), returnsNormally);
        expect(() => Logger.info('Info message'), returnsNormally);
        expect(() => Logger.warning('Warning message'), returnsNormally);
        expect(() => Logger.error('Error message'), returnsNormally);
      });

      test('should work with custom logger', () {
        final customLogger = ConsoleLoggerService(
          includeTimestamp: false,
          includeIcons: false,
        );
        Logger.setInstance(customLogger);

        expect(() => Logger.debug('Debug message'), returnsNormally);
        expect(() => Logger.info('Info message'), returnsNormally);
      });
    });
  });
}

/// Mock logger service for testing
class _MockLoggerService implements LoggerService {
  int debugCalls = 0;
  int infoCalls = 0;
  int warningCalls = 0;
  int errorCalls = 0;
  int logCalls = 0;

  String? lastDebugMessage;
  String? lastInfoMessage;
  String? lastWarningMessage;
  String? lastErrorMessage;
  String? lastLogMessage;
  LogLevel? lastLogLevel;
  Object? lastError;
  StackTrace? lastStackTrace;

  @override
  void debug(String message, {Object? error, StackTrace? stackTrace}) {
    debugCalls++;
    lastDebugMessage = message;
  }

  @override
  void info(String message, {Object? error, StackTrace? stackTrace}) {
    infoCalls++;
    lastInfoMessage = message;
  }

  @override
  void warning(String message, {Object? error, StackTrace? stackTrace}) {
    warningCalls++;
    lastWarningMessage = message;
  }

  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) {
    errorCalls++;
    lastErrorMessage = message;
    lastError = error;
    lastStackTrace = stackTrace;
  }

  @override
  void log(
    LogLevel level,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    logCalls++;
    lastLogLevel = level;
    lastLogMessage = message;
    lastError = error;
    lastStackTrace = stackTrace;
  }
}
