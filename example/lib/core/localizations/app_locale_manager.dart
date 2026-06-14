import 'package:core/core.dart';

class AppLocaleManager implements LocaleManager {
  final SharedPreferencesStorageClient _storage;

  AppLocaleManager(this._storage);

  @override
  Future<String?> getSavedLocaleCode() async {
    return _storage.read<String>(key: LocaleManager.localeKey);
  }

  @override
  Future<void> saveLocaleCode(String code) async {
    await _storage.write<String>(key: LocaleManager.localeKey, value: code);
  }

  @override
  Future<void> clearLocale() async {
    await _storage.delete(key: LocaleManager.localeKey);
  }
}
