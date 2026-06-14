import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:core/core.dart';
import 'package:example/core/app/app.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../core/app/app_initializer.dart';
import 'core/router/app_router.dart';

Future<void> main() async {
  await AppInitializer.configureApp(
    // Runs BEFORE runApp
    onInit: () async {
      await _loadEnvironment(); // Initialize the navigation service with your navigator key
      NavigationService.navigatorKey = navigatorKey;
    },
    // Runs INSIDE runApp
    builder: () async {
      // Get saved theme mode
      // On first open, default to light mode
      final savedThemeMode = await AdaptiveTheme.getThemeMode();
      final initialThemeMode = savedThemeMode ?? AdaptiveThemeMode.light;

      return MyApp(savedThemeMode: initialThemeMode);
    },
  );
}

Future<void> _loadEnvironment() async {
  try {
    await dotenv.load(fileName: '.env');
  } on FileNotFoundError catch (_) {
    if (!kReleaseMode) {
      debugPrint('[dotenv] .env file not found, skipping environment load.');
    }
  } catch (error, stackTrace) {
    debugPrint('[dotenv] Failed to load environment file: $error $stackTrace');
  }
}
