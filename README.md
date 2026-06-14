# Flutter Packages Collection

A collection of reusable, framework-agnostic Flutter packages for building scalable applications with clean architecture.
The packages sets a robust standard for building flutter apps using Riverpod state management, the package is driven from years of experience, trial and error, and considerable practice in design patterns and structure management from seasoned Flutter developers.

## 📦 Available Packages

### 🔧 [Core Package](./core)
Foundation package providing essential utilities and infrastructure.

**Features:**
- 🗺️ **Router**: Route generation with `@RouteAnnotation`, navigation service, error handling
- 🌍 **Localization**: Locale management and persistence
- 💾 **Storage**: Unified interface for SharedPreferences and FlutterSecureStorage

**[Read Core Setup Guide →](./core/SETUP.md)**

---

### 🌐 [Network Package](./network)
Comprehensive networking solution with error handling and state management.

**Features:**
- 🔌 **HTTP Client**: Dio-based network client with interceptors
- 🔄 **Connection**: Connectivity monitoring and status tracking
- 📊 **Result Types**: Type-safe result handling with `PageState` and `Result`
- 🚨 **Exception Handling**: Standardized network error types
- 📁 **Chunked Upload**: Large file upload with progress tracking

**[Read Network Setup Guide →](./network/SETUP.md)**

---

### 🎨 [UI Package](./ui)
(In development) Reusable UI components and widgets.

---

### 🗺️ [Map Integration Package](./map_integration)
Platform-agnostic map integration with Google Maps support.

**Features:**
- 📍 **Map Controller**: Camera control, markers, polylines
- 🌍 **Geocoding**: Address ↔ coordinates conversion
- 📏 **Utilities**: Distance, bearing, bounds calculations
- 🎨 **Themes**: Multiple map styling options
- 🔍 **Location Picker**: UI component for location selection

**[Read Map Integration Setup Guide →](./map_integration/SETUP.md)**

---

### 🧱 [Structure Bricks](./__bricks)
Mason bricks for code generation and scaffolding.
The bricks auto-generate code to set up the packages, which require configuring main services and provider code (state management, Riverpod).

**[Read Bricks Guide →](./__bricks/README.md)**

---

## 🚀 Quick Start

### Option 1: Git Dependencies (Recommended for External Apps)

Add packages to your app's `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Add only the packages you need
  core:
    git:
      url: https://github.com/yourusername/packages-repo.git
      path: core
      ref: main  # or use a specific tag/commit
  
  network:
    git:
      url: https://github.com/yourusername/packages-repo.git
      path: network
      ref: main
  
  map_integration:
    git:
      url: https://github.com/yourusername/packages-repo.git
      path: map_integration
      ref: main
```

Then run:
```bash
flutter pub get
```

### Option 2: Path Dependencies (For Monorepo)

```yaml
dependencies:
  core:
    path: ../packages/core
  
  network:
    path: ../packages/network
  
  map_integration:
    path: ../packages/map_integration
```

---

## 📚 Setup Guides

Each package requires app-level setup for dependency injection (Riverpod providers). **DO NOT** install these packages expecting them to work out of the box, instead, these packages serve more of a scaffolding purpose to layer out you flutter apps without the need to code main structure blocks like storage and networking .etc from scratch. Follow the setup guides:

1. **[Core Package Setup Guide](./core/SETUP.md)** - Router, Storage, Localization
2. **[Network Package Setup Guide](./network/SETUP.md)** - HTTP Client, Connection monitoring
3. **[Map Integration Setup Guide](./map_integration/SETUP.md)** - Maps, Geocoding, Location services

### Quick Setup with Mason Bricks

Instead of manually copying provider code, use Mason bricks to generate provider boilerplate:

```bash
# Install Mason CLI
dart pub global activate mason_cli

# Add the brick
mason add -g flutter_packages_providers --git-url https://github.com/yourusername/packages-repo --git-path __bricks/providers_brick

# Generate providers for a package
mason make flutter_packages_providers

# Follow the prompts:
# ? Which package providers? (core, network, all)
# ? Output directory? (lib/core/providers)
```

---

## 🏗️ Architecture Philosophy

These packages follow **clean architecture** principles:

1. **Framework Agnostic**: No Riverpod providers inside packages. Packages provide interfaces and business logic only.
2. **Dependency Inversion**: Apps wire dependencies using their chosen DI framework (Riverpod, GetIt, etc.)
3. **Reusability**: Packages can be used across multiple apps without modification.
4. **Type Safety**: Leverage Dart's strong type system for compile-time guarantees.
5. **Testability**: Every package includes comprehensive test suites.

---

## 📖 Package Details

### Core Package

```dart
import 'package:core/core.dart';

// Router
@RouteAnnotation(path: '/home', name: 'home')
class HomePage extends StatelessWidget { }

NavigationService.navigateTo(HomeRoute());

// Storage
final storage = SharedPreferencesStorageClient(prefs);
await storage.write('key', 'value');

// Localization
final service = LocaleService(localeManager: manager);
await service.changeLocale(AppLanguage.english);
```

### Network Package

```dart
import 'package:network/network.dart';

// HTTP Client
final client = DioNetworkClient(dio, [interceptor]);
final result = await client.request(endpoint, method: HttpMethod.get);

// Connection monitoring
final connectivity = ConnectivityPlusClient(connectivity);
connectivity.onStatusChange.listen((status) {
  print('Connection: $status');
});

// State management
PageState<User> state = PageState.loading();
state = PageState.success(data: user);
```

---

## 🧪 Testing

All packages include comprehensive test suites:

```bash
# Test individual package
cd packages/core
flutter test

cd packages/network
flutter test

# Test all packages
cd packages
for dir in core network ui; do
  cd $dir && flutter test && cd ..
done
```

---

## 📦 Package Dependencies

### Core Package
```yaml
dependencies:
  flutter:
    sdk: flutter
  go_router: ^14.6.2
  shared_preferences: ^2.3.3
  flutter_secure_storage: ^9.2.2
  rxdart: ^0.28.0
  collection: ^1.19.1

dev_dependencies:
  build_runner: ^2.4.14
  source_gen: ^1.5.0
  analyzer: ^6.9.0
```

### Network Package
```yaml
dependencies:
  flutter:
    sdk: flutter
  dio: ^5.7.0
  connectivity_plus: ^6.1.2
  freezed_annotation: ^2.4.4

dev_dependencies:
  freezed: ^2.5.7
  http_mock_adapter: ^0.6.1
  mocktail: ^1.0.4
```

---

## 🔄 Code Generation

Packages use `build_runner` for code generation:

```bash
# In your app (after setup)
dart run build_runner build --delete-conflicting-outputs

# Watch mode (auto-rebuild on file changes)
dart run build_runner watch --delete-conflicting-outputs

# Clean build
dart run build_runner clean
dart run build_runner build --delete-conflicting-outputs
```

---


## 📄 License

Each package includes its own LICENSE file. See individual package directories.

---

## 🆘 Troubleshooting

### "Package not found"
Ensure the Git URL and path are correct in `pubspec.yaml`.

### "Provider not found"
Did you follow the [Setup Guides](#-setup-guides)? Providers must be created at app level.

### "Build runner fails"
```bash
flutter clean
flutter pub get
dart run build_runner clean
dart run build_runner build --delete-conflicting-outputs
```

### "Tests fail"
```bash
cd packages/[package_name]
flutter pub get
flutter test
```

---

## Copyright
Developed, engineered, studied and maintained by AdnanKuZ
gitlab: https://gitlab.com/AdnanKuZ
email: adnankuza@gmail.com

**Happy coding!** 🚀
