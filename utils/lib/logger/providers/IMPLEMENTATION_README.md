# Logger Usage Guide

The logger package provides a **static interface** that doesn't require creating instances or setting up providers. You can use it directly without any setup!

## Quick Start (No Setup Required)

The simplest way to use the logger is with static methods:

```dart
import 'package:utils/utils.dart';

// Use directly without any setup
Logger.debug('Debug message');
Logger.info('Application started');
Logger.warning('API rate limit approaching');
Logger.error('Error occurred', error: exception, stackTrace: stackTrace);
```

## Optional: Custom Logger Instance

If you want to use a custom logger implementation or configure the default logger, you can set it once at app startup:

```dart
import 'package:utils/utils.dart';

void main() {
  // Option 1: Use default logger with custom configuration
  Logger.setInstance(
    ConsoleLoggerService(
      includeTimestamp: true,
      includeIcons: false, // Disable emojis for production
    ),
  );
  
  // Option 2: Use your own custom logger implementation
  // Logger.setInstance(MyCustomLoggerService());
  
  runApp(MyApp());
}
```

## Advanced: Using with Dependency Injection

If you prefer to use dependency injection (Riverpod/GetIt), you can still use the `LoggerService` interface directly:

### For Riverpod

Create your logger providers in your app (e.g., `lib/core/providers/logger_providers.dart`):

### For Riverpod

```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils/utils.dart';

part 'logger_providers.g.dart';

/// Provider for LoggerService
/// Uses ConsoleLoggerService as the default implementation
@Riverpod(keepAlive: true)
LoggerService loggerService(Ref ref) {
  return ConsoleLoggerService(
    includeTimestamp: true,
    includeIcons: true,
  );
}

/// Alternative: Logger without timestamp and icons (for production)
@Riverpod(keepAlive: true)
LoggerService productionLoggerService(Ref ref) {
  return ConsoleLoggerService(
    includeTimestamp: false,
    includeIcons: false,
  );
}
```

### For GetIt

```dart
import 'package:get_it/get_it.dart';
import 'package:utils/utils.dart';

final getIt = GetIt.instance;

void setupLogger() {
  getIt.registerSingleton<LoggerService>(
    ConsoleLoggerService(
      includeTimestamp: true,
      includeIcons: true,
    ),
  );
}
```

## Usage Examples

### Using Static Logger (Recommended - No Setup Required)

```dart
import 'package:utils/utils.dart';

class ApiService {
  Future<void> fetchData() async {
    try {
      Logger.info('Fetching data from API');
      
      // API call logic here
      final response = await http.get(Uri.parse('https://api.example.com'));
      
      Logger.debug('API response received: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        Logger.info('Data fetched successfully');
      } else {
        Logger.warning('API returned non-200 status: ${response.statusCode}');
      }
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to fetch data from API',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }
}
```

### Using with Dependency Injection (Optional)

```dart
import 'package:utils/utils.dart';

class ApiService {
  final LoggerService _logger;
  
  ApiService(this._logger);
  
  Future<void> fetchData() async {
    try {
      _logger.info('Fetching data from API');
      
      // API call logic here
      final response = await http.get(Uri.parse('https://api.example.com'));
      
      _logger.debug('API response received: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        _logger.info('Data fetched successfully');
      } else {
        _logger.warning('API returned non-200 status: ${response.statusCode}');
      }
    } catch (e, stackTrace) {
      _logger.error(
        'Failed to fetch data from API',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }
}
```

### In Widgets (Using Static Logger - Recommended)

```dart
import 'package:utils/utils.dart';

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Logger.info('Button pressed');
        // Handle button press
      },
      child: Text('Click Me'),
    );
  }
}
```

### In Widgets (with Riverpod - Optional)

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:utils/utils.dart';

class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logger = ref.read(loggerServiceProvider);
    
    return ElevatedButton(
      onPressed: () {
        logger.info('Button pressed');
        // Handle button press
      },
      child: Text('Click Me'),
    );
  }
}
```

### In Widgets (with GetIt - Optional)

```dart
import 'package:utils/utils.dart';
import 'package:your_app/core/di/injection.dart'; // Your GetIt instance

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final logger = getIt<LoggerService>();
    
    return ElevatedButton(
      onPressed: () {
        logger.info('Button pressed');
        // Handle button press
      },
      child: Text('Click Me'),
    );
  }
}
```

## Log Levels

The logger supports four log levels:

- **debug**: Detailed information for debugging (🐛)
- **info**: General informational messages (ℹ️)
- **warning**: Warning messages indicating potential issues (⚠️)
- **error**: Error messages indicating failures (❌)

## Example Output

With default configuration (timestamp and icons enabled):

```
[2024-01-15T10:30:45.123Z] ℹ️ INFO   : Fetching data from API
[2024-01-15T10:30:45.456Z] 🐛 DEBUG  : API response received: 200
[2024-01-15T10:30:45.789Z] ❌ ERROR  : Failed to fetch data from API
Error: Connection timeout
Stack trace:
#0      ApiService.fetchData (package:app/services/api_service.dart:42:5)
...
```

## Custom Implementations

You can create custom logger implementations by implementing the `LoggerService` interface:

```dart
import 'package:utils/utils.dart';

class FileLoggerService implements LoggerService {
  final File logFile;
  
  FileLoggerService(this.logFile);
  
  @override
  void debug(String message, {Object? error, StackTrace? stackTrace}) {
    _writeToFile(LogLevel.debug, message, error: error, stackTrace: stackTrace);
  }
  
  @override
  void info(String message, {Object? error, StackTrace? stackTrace}) {
    _writeToFile(LogLevel.info, message, error: error, stackTrace: stackTrace);
  }
  
  @override
  void warning(String message, {Object? error, StackTrace? stackTrace}) {
    _writeToFile(LogLevel.warning, message, error: error, stackTrace: stackTrace);
  }
  
  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) {
    _writeToFile(LogLevel.error, message, error: error, stackTrace: stackTrace);
  }
  
  @override
  void log(LogLevel level, String message, {Object? error, StackTrace? stackTrace}) {
    _writeToFile(level, message, error: error, stackTrace: stackTrace);
  }
  
  void _writeToFile(LogLevel level, String message, {Object? error, StackTrace? stackTrace}) {
    final logEntry = '[$level] $message';
    logFile.writeAsStringSync('$logEntry\n', mode: FileMode.append);
  }
}
```
