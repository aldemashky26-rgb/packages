import 'dart:ui';

/// Interface for managing locale persistence
/// Implement this using your preferred storage (SharedPreferences, SecureStorage, etc.)
abstract class LocaleManager {
  /// Storage key for the locale
  static const String localeKey = 'app_locale';

  /// Get the saved locale code, or null if not set
  Future<String?> getSavedLocaleCode();

  /// Save the locale code
  Future<void> saveLocaleCode(String code);

  /// Clear the saved locale
  Future<void> clearLocale();
}

/// Extension on LocaleManager for convenience methods
extension LocaleManagerX on LocaleManager {
  /// Get the saved locale as a Locale object
  Future<Locale?> getSavedLocale() async {
    final code = await getSavedLocaleCode();
    return code != null ? Locale(code) : null;
  }

  /// Save a Locale object
  Future<void> saveLocale(Locale locale) async {
    await saveLocaleCode(locale.languageCode);
  }
}
