# Core Package - Setup Guide

The `core` package provides **infrastructure** (router, storage, localization) but **no Riverpod providers**. You must create providers in your app to wire dependencies.

## 📦 Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Core package
  core:
    git:
      url: https://github.com/AdnanKuZ/packages.git
      path: core
      ref: master
  
  # Required peer dependencies
  flutter_secure_storage: ^10.0.0
  shared_preferences: ^2.5.4
  go_router: ^17.1.0
  flutter_riverpod: ^3.1.0
  riverpod_annotation: ^4.0.0

dev_dependencies:
  build_runner: ^2.11.1
  riverpod_generator: ^4.0.0
```

Then run:
```bash
flutter pub get
```

---

## 🗂️ What's Included

### 1. Router
- Route generation with `@RouteAnnotation`
- Navigation service for programmatic navigation
- Error handling abstractions
- Navigator observers

### 2. Storage
- Unified storage interface (`StorageClient`)
- SharedPreferences implementation
- FlutterSecureStorage implementation
- Exception handling

### 3. Localization
- Locale management service
- Locale persistence interface
- Language utilities

---
## 🚀 Setup Instructions
**[Read SETUP Guide →](./SETUP.MD)**