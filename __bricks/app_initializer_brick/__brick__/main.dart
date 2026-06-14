import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '{{app_widget_import}}';
import 'core/app/app_initializer.dart';

Future<void> main() async {
  await AppInitializer.configureApp(
    // Runs BEFORE runApp
    onInit: () async {
      await _loadEnvironment();
    },
    // Runs INSIDE runApp
    builder: () async {
      // Get saved theme mode
      // On first open, default to light mode
      final savedThemeMode = await AdaptiveTheme.getThemeMode();
      final initialThemeMode = savedThemeMode ?? AdaptiveThemeMode.light;

      return {{app_widget_class}}(savedThemeMode: initialThemeMode);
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

