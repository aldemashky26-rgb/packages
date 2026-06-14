import 'dart:ui';

import 'locale_manager.dart';
import 'utils/app_language.dart';

/// Service that handles locale logic
/// This can be used directly or wrapped in a Riverpod controller at app level
class LocaleService {
  final LocaleManager _localeManager;
  final AppLanguage _defaultLanguage;

  LocaleService({
    required LocaleManager localeManager,
    AppLanguage? defaultLanguage,
  })  : _localeManager = localeManager,
        _defaultLanguage = defaultLanguage ?? AppLanguage.defaultLanguage;

  /// Get the default language
  AppLanguage get defaultLanguage => _defaultLanguage;

  /// Get all supported locales
  List<Locale> get supportedLocales => AppLanguage.supportedLocales;

  /// Get all supported languages
  List<AppLanguage> get supportedLanguages => AppLanguage.values;

  /// Initialize and get the initial locale
  /// Returns saved locale or default locale
  Future<Locale> getInitialLocale() async {
    final savedCode = await _localeManager.getSavedLocaleCode();

    if (savedCode != null) {
      final language = AppLanguage.fromCode(savedCode);
      if (language != null) {
        return language.toLocale();
      }
    }

    return _defaultLanguage.toLocale();
  }

  /// Initialize and get the initial language
  /// Returns saved language or default language
  Future<AppLanguage> getInitialLanguage() async {
    final savedCode = await _localeManager.getSavedLocaleCode();

    if (savedCode != null) {
      final language = AppLanguage.fromCode(savedCode);
      if (language != null) {
        return language;
      }
    }

    return _defaultLanguage;
  }

  /// Change the locale and persist it
  Future<Locale> changeLocale(AppLanguage language) async {
    await _localeManager.saveLocaleCode(language.code);
    return language.toLocale();
  }

  /// Change the locale by code and persist it
  /// Returns the new locale, or null if the code is not supported
  Future<Locale?> changeLocaleByCode(String code) async {
    final language = AppLanguage.fromCode(code);
    if (language == null) return null;

    await _localeManager.saveLocaleCode(code);
    return language.toLocale();
  }

  /// Toggle between languages (useful for 2-language apps)
  Future<AppLanguage> toggleLanguage(AppLanguage currentLanguage) async {
    final languages = AppLanguage.values;
    final currentIndex = languages.indexOf(currentLanguage);
    final nextIndex = (currentIndex + 1) % languages.length;
    final nextLanguage = languages[nextIndex];

    await _localeManager.saveLocaleCode(nextLanguage.code);
    return nextLanguage;
  }

  /// Reset to default locale
  Future<Locale> resetToDefault() async {
    await _localeManager.saveLocaleCode(_defaultLanguage.code);
    return _defaultLanguage.toLocale();
  }

  /// Clear saved locale (will use system locale on next init)
  Future<void> clearSavedLocale() async {
    await _localeManager.clearLocale();
  }

  /// Resolve the locale callback for MaterialApp.localeResolutionCallback
  /// Returns a function that resolves the best matching locale
  Locale? Function(Locale?, Iterable<Locale>) get localeResolutionCallback {
    return (deviceLocale, supportedLocales) {
      if (deviceLocale != null) {
        for (final locale in supportedLocales) {
          if (locale.languageCode == deviceLocale.languageCode) {
            return locale;
          }
        }
      }
      return _defaultLanguage.toLocale();
    };
  }

  /// Check if a locale is supported
  bool isLocaleSupported(Locale locale) {
    return AppLanguage.fromLocale(locale) != null;
  }

  /// Check if a language code is supported
  bool isCodeSupported(String code) {
    return AppLanguage.fromCode(code) != null;
  }

  /// Get AppLanguage from current locale
  AppLanguage? getLanguageFromLocale(Locale locale) {
    return AppLanguage.fromLocale(locale);
  }
}
