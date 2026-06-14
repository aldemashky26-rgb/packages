// lib/core/providers/locale_providers.dart
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:core/core.dart';

import 'storage_providers.dart'; // Your storage providers
import '../localization/app_locale_manager.dart';

part 'locale_providers.g.dart';

/// Provider for LocaleManager
@Riverpod(keepAlive: true)
LocaleManager localeManager(Ref ref) {
  final storage = ref.read(sharedPreferencesStorageClientProvider);
  return AppLocaleManager(storage);
}

/// Provider for LocaleService
@Riverpod(keepAlive: true)
LocaleService localeService(Ref ref) {
  final manager = ref.read(localeManagerProvider);
  return LocaleService(
    localeManager: manager,
    defaultLanguage: AppLanguage.english, // Your default language
  );
}

/// Locale Controller - manages the current locale state
@Riverpod(keepAlive: true)
class LocaleController extends _$LocaleController {
  late LocaleService _localeService;

  @override
  Locale build() {
    _localeService = ref.read(localeServiceProvider);
    // Return default, actual locale will be set after async init
    return _localeService.defaultLanguage.toLocale();
  }

  /// Initialize the locale from storage
  Future<void> initialize() async {
    state = await _localeService.getInitialLocale();
  }

  /// Change the current locale
  Future<void> changeLocale(AppLanguage language) async {
    state = await _localeService.changeLocale(language);
  }

  /// Toggle between languages
  Future<void> toggleLanguage() async {
    final currentLanguage = AppLanguage.fromLocale(state);
    if (currentLanguage != null) {
      final newLanguage = await _localeService.toggleLanguage(currentLanguage);
      state = newLanguage.toLocale();
    }
  }

  /// Get current language
  AppLanguage? get currentLanguage => AppLanguage.fromLocale(state);

  /// Check if current locale is RTL
  bool get isRTL => currentLanguage?.isRTL ?? false;
}
