import 'dart:ui';

/// Enum representing supported languages in the application
enum AppLanguage {
  /// English language
  english('en', 'English', TextDirection.ltr),

  /// Arabic language
  arabic('ar', 'العربية', TextDirection.rtl);

  /// Language code (ISO 639-1)
  final String code;

  /// Display name of the language
  final String displayName;

  /// Text direction for this language
  final TextDirection textDirection;

  const AppLanguage(
    this.code,
    this.displayName,
    this.textDirection,
  );

  /// Convert AppLanguage to Flutter Locale
  Locale toLocale() => Locale(code);

  /// Get AppLanguage from language code
  static AppLanguage? fromCode(String code) {
    try {
      return AppLanguage.values.firstWhere(
        (lang) => lang.code == code,
      );
    } catch (e) {
      return null;
    }
  }

  /// Get AppLanguage from Locale object
  static AppLanguage? fromLocale(Locale locale) {
    return fromCode(locale.languageCode);
  }

  /// Check if this language is RTL (Right-to-Left)
  bool get isRTL => textDirection == TextDirection.rtl;

  /// Check if this language is LTR (Left-to-Right)
  bool get isLTR => textDirection == TextDirection.ltr;

  /// Get all supported language codes
  static List<String> get supportedCodes =>
      AppLanguage.values.map((lang) => lang.code).toList();

  /// Get all supported locales
  static List<Locale> get supportedLocales =>
      AppLanguage.values.map((lang) => lang.toLocale()).toList();

  /// Get default language (first in the enum)
  static AppLanguage get defaultLanguage => AppLanguage.values.first;

  /// Get all RTL languages
  static List<AppLanguage> get rtlLanguages =>
      AppLanguage.values.where((lang) => lang.isRTL).toList();

  /// Get all LTR languages
  static List<AppLanguage> get ltrLanguages =>
      AppLanguage.values.where((lang) => lang.isLTR).toList();
}
