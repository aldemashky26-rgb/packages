## 🚀 Setup Instructions

### 1️⃣ Router Setup

#### Step 1: Create `lib/core/router/app_router.dart`

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:core/core.dart';

// Import generated routes file (will be created by build_runner)
import 'routes/app_routes.g.dart';

part 'app_router.g.dart';

/// Global navigator key for the app
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// Provider for navigation observers
@Riverpod(keepAlive: true)
List<NavigatorObserver> navigatorObservers(NavigatorObserversRef ref) {
  return [
    MyNavigatorObserver(), // From core package
    // Add your custom observers here (Firebase Analytics, etc.)
  ];
}

/// Provider for error handler
@Riverpod(keepAlive: true)
NavExceptionHandler navErrorHandler(NavErrorHandlerRef ref) {
  return NavExceptionHandler(); // From core package
}

/// Provider for error screen builder
@Riverpod(keepAlive: true)
RouterErrorBuilder errorScreenBuilder(ErrorScreenBuilderRef ref) {
  return const RouterErrorBuilder(); // From core package (or your custom)
}

/// Main router provider
@Riverpod(keepAlive: true)
GoRouter router(RouterRef ref) {
  final errorHandler = ref.watch(navErrorHandlerProvider);
  final observers = ref.watch(navigatorObserversProvider);
  final errorBuilder = ref.watch(errorScreenBuilderProvider);

  return GoRouter(
    initialLocation: '/',
    navigatorKey: navigatorKey,
    debugLogDiagnostics: true,
    routes: RouteHelper().toGoRoutes(appRoutes), // appRoutes from generated file
    errorBuilder: (context, state) =>
        errorBuilder.buildErrorScreen(context, state, errorHandler),
    redirect: (context, state) => _handleRedirect(context, state, ref),
    observers: observers,
  );
}

/// Redirect logic - customize for your authentication needs
String? _handleRedirect(BuildContext context, GoRouterState state, RouterRef ref) {
  final location = state.uri.path;

  // Allow root path
  if (location == '/' || location.isEmpty) {
    return null;
  }

  // TODO: Add your authentication logic
  // Example:
  // final authState = ref.read(authProvider);
  // if (!authState.isLoggedIn && location != '/sign-in') {
  //   return '/sign-in';
  // }
  //
  // Check route audience
  // final route = RouteHelper().getRouteByPath(location, appRoutes);
  // if (route != null) {
  //   switch (route.audience) {
  //     case RouteAudience.userOnly:
  //       if (!authState.isUser) return '/unauthorized';
  //     case RouteAudience.vendorOnly:
  //       if (!authState.isVendor) return '/unauthorized';
  //     case RouteAudience.any:
  //       break;
  //   }
  // }

  return null; // Allow navigation
}
```

#### Step 2: Initialize NavigationService in `main.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:core/core.dart';

import 'core/router/app_router.dart';

void main() {
  // Initialize the navigation service with your navigator key
  NavigationService.navigatorKey = navigatorKey;
  
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      routerConfig: router,
      title: 'Your App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
    );
  }
}
```

#### Step 3: Create Routes with `@RouteAnnotation`

```dart
// lib/features/home/presentation/pages/home_page.dart
import 'package:flutter/material.dart';
import 'package:core/core.dart';

@RouteAnnotation(path: '/home', name: 'home')
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => NavigationService.pushTo(DetailsRoute()),
          child: const Text('Go to Details'),
        ),
      ),
    );
  }
}
```

#### Step 4: Run Code Generation

```bash
dart run build_runner build --delete-conflicting-outputs
```

This generates:
- `lib/core/router/app_router.g.dart` (Riverpod providers)
- `lib/core/router/routes/home_page.route.dart` (Route class)
- `lib/core/router/routes/app_routes.g.dart` (List of all routes)

#### Usage

```dart
// Navigate between routes
NavigationService.navigateTo(HomeRoute());
NavigationService.pushTo(DetailsRoute(), params: {'id': '123'});
NavigationService.goBack();
NavigationService.popAll();
NavigationService.popAllAndPush(LoginRoute());
```

---

### 2️⃣ Storage Setup

#### Step 1: Create `lib/core/storage/storage_providers.dart`

```dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:core/core.dart';

part 'storage_providers.g.dart';

/// Provider for SharedPreferences instance
@Riverpod(keepAlive: true)
Future<SharedPreferences> sharedPreferences(SharedPreferencesRef ref) async {
  return await SharedPreferences.getInstance();
}

/// Provider for FlutterSecureStorage instance
@Riverpod(keepAlive: true)
FlutterSecureStorage flutterSecureStorage(FlutterSecureStorageRef ref) {
  return const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );
}

/// Provider for SharedPreferences storage client
@riverpod
Future<StorageClient> sharedPreferencesStorageClient(
  SharedPreferencesStorageClientRef ref,
) async {
  final prefs = await ref.watch(sharedPreferencesProvider.future);
  return SharedPreferencesStorageClient(prefs);
}

/// Provider for secure storage client
@riverpod
StorageClient secureStorageClient(SecureStorageClientRef ref) {
  final secureStorage = ref.watch(flutterSecureStorageProvider);
  return SecureStorageClient(secureStorage);
}
```

#### Step 2: Generate Providers

```bash
dart run build_runner build --delete-conflicting-outputs
```

#### Usage

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/storage/storage_providers.dart';

class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storageAsync = ref.watch(sharedPreferencesStorageClientProvider);
    
    return storageAsync.when(
      data: (storage) => ElevatedButton(
        onPressed: () async {
          await storage.write('key', 'value');
          final value = await storage.read<String>('key');
          print('Stored value: $value');
        },
        child: const Text('Test Storage'),
      ),
      loading: () => CircularProgressIndicator(),
      error: (err, stack) => Text('Error: $err'),
    );
  }
}

// Or use secure storage
final secureStorage = ref.watch(secureStorageClientProvider);
await secureStorage.write('token', 'secret_token');
```

---

### 3️⃣ Localization Setup

#### Step 1: Create Locale Manager Implementation

```dart
// lib/core/localization/storage_locale_manager.dart
import 'dart:ui';
import 'package:core/core.dart';

/// Locale manager using storage client
class StorageLocaleManager implements LocaleManager {
  final StorageClient _storage;
  static const String _localeKey = 'app_locale';

  StorageLocaleManager(this._storage);

  @override
  Future<void> saveLocale(Locale locale) async {
    await _storage.write(_localeKey, locale.languageCode);
  }

  @override
  Future<Locale?> getLocale() async {
    final languageCode = await _storage.read<String>(_localeKey);
    if (languageCode == null) return null;
    return Locale(languageCode);
  }

  @override
  Future<void> clearLocale() async {
    await _storage.delete(_localeKey);
  }
}
```

#### Step 2: Create `lib/core/localization/localization_providers.dart`

```dart
import 'dart:ui';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:core/core.dart';

import '../storage/storage_providers.dart';
import 'storage_locale_manager.dart';

part 'localization_providers.g.dart';

/// Provider for locale manager
@riverpod
Future<LocaleManager> localeManager(LocaleManagerRef ref) async {
  final storage = await ref.watch(sharedPreferencesStorageClientProvider.future);
  return StorageLocaleManager(storage);
}

/// Provider for locale service
@Riverpod(keepAlive: true)
Future<LocaleService> localeService(LocaleServiceRef ref) async {
  final manager = await ref.watch(localeManagerProvider.future);
  final service = LocaleService(
    localeManager: manager,
    defaultLanguage: AppLanguage.english,
  );
  await service.init();
  return service;
}

/// Provider for current locale (stream)
@riverpod
Stream<Locale> currentLocale(CurrentLocaleRef ref) async* {
  final service = await ref.watch(localeServiceProvider.future);
  yield* service.onLocaleChanged;
}
```

#### Step 3: Wire Up in `main.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/localization/localization_providers.dart';
import 'core/router/app_router.dart';

// ... main() and NavigationService.navigatorKey initialization

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final localeAsync = ref.watch(currentLocaleProvider);

    return localeAsync.when(
      data: (locale) => MaterialApp.router(
        routerConfig: router,
        title: 'Your App',
        
        // Localization
        locale: locale,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          // Add your app's localization delegate here
        ],
        supportedLocales: const [
          Locale('en', ''),
          Locale('ar', ''),
        ],
        
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
      ),
      loading: () => const MaterialApp(
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
      error: (err, stack) => MaterialApp(
        home: Scaffold(body: Center(child: Text('Error: $err'))),
      ),
    );
  }
}
```

#### Usage

```dart
// Change locale
final service = await ref.read(localeServiceProvider.future);
await service.changeLocale(AppLanguage.arabic);

// Toggle language
await service.toggleLanguage();

// Get current locale
final locale = ref.watch(currentLocaleProvider).value;
```

---

## 📁 Project Structure

After setup, your app should look like:

```
your_app/
├── lib/
│   ├── core/
│   │   ├── router/
│   │   │   ├── app_router.dart         # ← Create this
│   │   │   ├── app_router.g.dart       # ← Generated
│   │   │   └── routes/
│   │   │       ├── app_routes.g.dart   # ← Generated
│   │   │       └── *.route.dart        # ← Generated for each page
│   │   ├── storage/
│   │   │   ├── storage_providers.dart  # ← Create this
│   │   │   └── storage_providers.g.dart # ← Generated
│   │   └── localization/
│   │       ├── storage_locale_manager.dart # ← Create this
│   │       ├── localization_providers.dart # ← Create this
│   │       └── localization_providers.g.dart # ← Generated
│   ├── features/
│   │   └── home/
│   │       └── presentation/
│   │           └── pages/
│   │               └── home_page.dart  # ← Add @RouteAnnotation
│   └── main.dart
└── pubspec.yaml
```

---

## 🛠️ Build Configuration

Create `build.yaml` in your app root (optional, for custom route generation):

```yaml
targets:
  $default:
    builders:
      core|route_generator:
        enabled: true
        generate_for:
          - lib/**/*_page.dart
```

---


## 🆘 Troubleshooting

### Build runner fails with "No part directive"
Add `part 'filename.g.dart';` to the top of files using `@riverpod` annotations.

### NavigationService doesn't work
Ensure you initialized the navigator key:
```dart
NavigationService.navigatorKey = navigatorKey;
```

### Routes not generating
- Check that pages have `@RouteAnnotation`
- Run `dart run build_runner clean && dart run build_runner build --delete-conflicting-outputs`
- Check `build.yaml` is configured correctly

### Locale not persisting
Ensure `StorageLocaleManager` is using a persistent storage client (SharedPreferences, not in-memory).

---

**Setup complete!** 🎉 Now you can use the core package in your app.
