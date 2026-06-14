import 'package:flutter_test/flutter_test.dart';
import 'package:utils/logger/console_logger_service.dart';
import 'package:utils/logger/enums.dart';
import 'package:utils/logger/logger_exception.dart';

void main() {
  group('ConsoleLoggerService', () {
    late ConsoleLoggerService logger;
    setUp(() {
      logger = ConsoleLoggerService();
    });

    group('debug', () {
      test('should log debug message without throwing', () {
        expect(() => logger.debug('Test debug message'), returnsNormally);
      });

      test('should log debug message with error', () {
        final error = Exception('Test error');
        expect(
          () => logger.debug('Test debug message', error: error),
          returnsNormally,
        );
      });

      test('should log debug message with stack trace', () {
        final stackTrace = StackTrace.current;
        expect(
          () => logger.debug('Test debug message', stackTrace: stackTrace),
          returnsNormally,
        );
      });

      test('should log debug message with error and stack trace', () {
        final error = Exception('Test error');
        final stackTrace = StackTrace.current;
        expect(
          () => logger.debug(
            'Test debug message',
            error: error,
            stackTrace: stackTrace,
          ),
          returnsNormally,
        );
      });
    });

    group('info', () {
      test('should log info message without throwing', () {
        expect(() => logger.info('Test info message'), returnsNormally);
      });

      test('should log info message with error', () {
        final error = Exception('Test error');
        expect(
          () => logger.info('Test info message', error: error),
          returnsNormally,
        );
      });

      test('should log info message with stack trace', () {
        final stackTrace = StackTrace.current;
        expect(
          () => logger.info('Test info message', stackTrace: stackTrace),
          returnsNormally,
        );
      });
    });

    group('warning', () {
      test('should log warning message without throwing', () {
        expect(() => logger.warning('Test warning message'), returnsNormally);
      });

      test('should log warning message with error', () {
        final error = Exception('Test error');
        expect(
          () => logger.warning('Test warning message', error: error),
          returnsNormally,
        );
      });

      test('should log warning message with stack trace', () {
        final stackTrace = StackTrace.current;
        expect(
          () => logger.warning('Test warning message', stackTrace: stackTrace),
          returnsNormally,
        );
      });
    });

    group('error', () {
      test('should log error message without throwing', () {
        expect(() => logger.error('Test error message'), returnsNormally);
      });

      test('should log error message with error', () {
        final error = Exception('Test error');
        expect(
          () => logger.error('Test error message', error: error),
          returnsNormally,
        );
      });

      test('should log error message with stack trace', () {
        final stackTrace = StackTrace.current;
        expect(
          () => logger.error('Test error message', stackTrace: stackTrace),
          returnsNormally,
        );
      });

      test('should log error message with error and stack trace', () {
        final error = Exception('Test error');
        final stackTrace = StackTrace.current;
        expect(
          () => logger.error(
            'Test error message',
            error: error,
            stackTrace: stackTrace,
          ),
          returnsNormally,
        );
      });
    });

    group('log', () {
      test('should log at debug level', () {
        expect(
          () => logger.log(LogLevel.debug, 'Test message'),
          returnsNormally,
        );
      });

      test('should log at info level', () {
        expect(
          () => logger.log(LogLevel.info, 'Test message'),
          returnsNormally,
        );
      });

      test('should log at warning level', () {
        expect(
          () => logger.log(LogLevel.warning, 'Test message'),
          returnsNormally,
        );
      });

      test('should log at error level', () {
        expect(
          () => logger.log(LogLevel.error, 'Test message'),
          returnsNormally,
        );
      });

      test('should log with error at any level', () {
        final error = Exception('Test error');
        for (final level in LogLevel.values) {
          expect(
            () => logger.log(level, 'Test message', error: error),
            returnsNormally,
          );
        }
      });

      test('should log with stack trace at any level', () {
        final stackTrace = StackTrace.current;
        for (final level in LogLevel.values) {
          expect(
            () => logger.log(level, 'Test message', stackTrace: stackTrace),
            returnsNormally,
          );
        }
      });
    });

    group('configuration', () {
      test('should create logger with timestamp enabled by default', () {
        final loggerWithTimestamp = ConsoleLoggerService();
        expect(() => loggerWithTimestamp.info('Test'), returnsNormally);
      });

      test('should create logger without timestamp', () {
        final loggerWithoutTimestamp = ConsoleLoggerService(
          includeTimestamp: false,
        );
        expect(() => loggerWithoutTimestamp.info('Test'), returnsNormally);
      });

      test('should create logger with icons enabled by default', () {
        final loggerWithIcons = ConsoleLoggerService();
        expect(() => loggerWithIcons.info('Test'), returnsNormally);
      });

      test('should create logger without icons', () {
        final loggerWithoutIcons = ConsoleLoggerService(includeIcons: false);
        expect(() => loggerWithoutIcons.info('Test'), returnsNormally);
      });

      test('should create logger with custom configuration', () {
        final customLogger = ConsoleLoggerService(
          includeTimestamp: false,
          includeIcons: false,
        );
        expect(() => customLogger.info('Test'), returnsNormally);
      });
    });
  });

  group('LoggerException', () {
    test('should create exception with message', () {
      final exception = LoggerException(message: 'Test error');
      expect(exception.message, 'Test error');
      expect(exception.logLevel, isNull);
      expect(exception.originalError, isNull);
    });

    test('should create exception with message and log level', () {
      final exception = LoggerException(
        message: 'Test error',
        logLevel: LogLevel.error,
      );
      expect(exception.message, 'Test error');
      expect(exception.logLevel, LogLevel.error);
      expect(exception.originalError, isNull);
    });

    test('should create exception with message and original error', () {
      final originalError = Exception('Original');
      final exception = LoggerException(
        message: 'Test error',
        originalError: originalError,
      );
      expect(exception.message, 'Test error');
      expect(exception.originalError, originalError);
    });

    test('should create exception with all fields', () {
      final originalError = Exception('Original');
      final exception = LoggerException(
        message: 'Test error',
        logLevel: LogLevel.error,
        originalError: originalError,
      );
      expect(exception.message, 'Test error');
      expect(exception.logLevel, LogLevel.error);
      expect(exception.originalError, originalError);
    });

    test('should format toString correctly without log level or error', () {
      final exception = LoggerException(message: 'Test error');
      expect(exception.toString(), 'LoggerException: Test error');
    });

    test('should format toString correctly with log level', () {
      final exception = LoggerException(
        message: 'Test error',
        logLevel: LogLevel.error,
      );
      expect(exception.toString(), contains('LoggerException: Test error'));
      expect(exception.toString(), contains('(error)'));
    });

    test('should format toString correctly with original error', () {
      final originalError = Exception('Original');
      final exception = LoggerException(
        message: 'Test error',
        originalError: originalError,
      );
      final toString = exception.toString();
      expect(toString, contains('LoggerException: Test error'));
      expect(toString, contains('Original error:'));
    });

    test('should format toString correctly with all fields', () {
      final originalError = Exception('Original');
      final exception = LoggerException(
        message: 'Test error',
        logLevel: LogLevel.error,
        originalError: originalError,
      );
      final toString = exception.toString();
      expect(toString, contains('LoggerException: Test error'));
      expect(toString, contains('(error)'));
      expect(toString, contains('Original error:'));
    });
  });

  group('LogLevel', () {
    test('should have all expected log levels', () {
      expect(LogLevel.values.length, 4);
      expect(LogLevel.values, contains(LogLevel.debug));
      expect(LogLevel.values, contains(LogLevel.info));
      expect(LogLevel.values, contains(LogLevel.warning));
      expect(LogLevel.values, contains(LogLevel.error));
    });

    test('should have correct enum names', () {
      expect(LogLevel.debug.name, 'debug');
      expect(LogLevel.info.name, 'info');
      expect(LogLevel.warning.name, 'warning');
      expect(LogLevel.error.name, 'error');
    });
  });
}
