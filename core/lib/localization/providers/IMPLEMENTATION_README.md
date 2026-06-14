# Localization Providers Setup

This folder is reserved for app-level localization providers. The `core` package provides building blocks (LocaleService, LocaleManager, AppLanguage) but not app-specific Riverpod providers.

## Setup at App Level

### 1. Create LocaleManager Implementation

First, implement `LocaleManager` using your storage client:

```dart
// lib/core/localization/app_locale_manager.dart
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
```

### 2. Create Riverpod Providers

```dart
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
```

### 3. Initialize in main.dart

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final sharedPreferences = await SharedPreferences.getInstance();
  
  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();
    // Initialize locale after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(localeControllerProvider.notifier).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(localeControllerProvider);
    final localeService = ref.read(localeServiceProvider);

    return MaterialApp(
      locale: locale,
      supportedLocales: localeService.supportedLocales,
      localeResolutionCallback: localeService.localeResolutionCallback,
      localizationsDelegates: [
        // Your localization delegates
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertino Localizations.delegate,
      ],
      // ...
    );
  }
}
```

### 4. Usage in Widgets

```dart
class LanguageSwitcher extends ConsumerWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(localeControllerProvider.notifier);
    final currentLanguage = controller.currentLanguage;

    return DropdownButton<AppLanguage>(
      value: currentLanguage,
      items: AppLanguage.values.map((lang) {
        return DropdownMenuItem(
          value: lang,
          child: Text(lang.displayName),
        );
      }).toList(),
      onChanged: (language) {
        if (language != null) {
          controller.changeLocale(language);
        }
      },
    );
  }
}

// Or for a simple toggle button (2 languages)
class LanguageToggleButton extends ConsumerWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(localeControllerProvider.notifier);

    return IconButton(
      icon: const Icon(Icons.language),
      onPressed: () => controller.toggleLanguage(),
    );
  }
}
```

## Adding More Languages

To add more languages, modify `AppLanguage` enum in the core package:

```dart
enum AppLanguage {
  arabic('ar', 'العربية', TextDirection.rtl),
  english('en', 'English', TextDirection.ltr),
  french('fr', 'Français', TextDirection.ltr),
  spanish('es', 'Español', TextDirection.ltr);
  // Add more...
}
```

