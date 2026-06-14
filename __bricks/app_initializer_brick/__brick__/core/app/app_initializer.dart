import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:{{app_package}}/core/storage/providers/storage_providers.dart';

import '../../firebase_options.dart';

/// Handles application initialization and error handling.
class AppInitializer {
  const AppInitializer._();

  /// Configure and bootstrap the application.
  ///
  /// [builder]: Returns the root Widget of the app.
  /// [onInit]: Optional async callback to run initialization logic
  ///           (env vars, theme checks, etc.) before the app mounts.
  /// [initializeFirebase]: Whether to initialize Firebase. Default is true.
  static Future<void> configureApp({
    required FutureOr<Widget> Function() builder,
    Future<void> Function()? onInit,
    bool initializeFirebase = true,
  }) async {
    // Handle Flutter framework errors
    FlutterError.onError = (details) {
      log(
        details.exceptionAsString(),
        name: 'FlutterError',
        stackTrace: details.stack,
        error: details.exception,
      );
    };

    // Custom error widget for production
    ErrorWidget.builder = (details) {
      return Material(
        child: Container(
          color: Colors.white,
          child: const Center(
            child: Text(
              'Something went wrong',
              style: TextStyle(color: Colors.black),
            ),
          ),
        ),
      );
    };

    // Run app with zone error handling
    await runZonedGuarded(
      () async {
        WidgetsFlutterBinding.ensureInitialized();

        if (initializeFirebase) {
          await Firebase.initializeApp(
            options: DefaultFirebaseOptions.currentPlatform,
          );
        }

        // Initialize SharedPreferences
        final prefs = await SharedPreferences.getInstance();

        // Initialize FlutterSecureStorage
        final flutterSecureStorage = const FlutterSecureStorage(
          aOptions: AndroidOptions(encryptedSharedPreferences: true),
          iOptions: IOSOptions(
            accessibility: KeychainAccessibility.first_unlock_this_device,
          ),
        );

        // Run the user-defined custom initialization (env, theme, etc.)
        if (onInit != null) {
          await onInit();
        }

        // Create a ProviderScope, build and run the app
        runApp(
          ProviderScope(
            overrides: [
              sharedPreferencesProvider.overrideWithValue(prefs),
              flutterSecureStorageProvider.overrideWithValue(
                flutterSecureStorage,
              ),
            ],
            child: await builder(),
          ),
        );
      },
      (error, stackTrace) {
        log(
          error.toString(),
          name: 'ZonedGuardedError',
          stackTrace: stackTrace,
          error: error,
        );
      },
    );
  }
}

