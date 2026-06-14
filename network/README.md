# Network Package - Setup Guide

The `network` package provides **networking infrastructure** (HTTP client, connectivity monitoring, error handling) but **no Riverpod providers**. You must create providers in your app to wire dependencies.

## 📦 Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Network package
  network:
    git:
      url: https://github.com/yourusername/packages-repo.git
      path: network
      ref: main
  
  # Required peer dependencies
  dio: ^5.7.0
  flutter_riverpod: ^2.6.1
  riverpod_annotation: ^2.6.1
  connectivity_plus: ^6.1.2
  flutter_dotenv: ^5.2.1  # For environment variables (optional)

dev_dependencies:
  build_runner: ^2.4.14
  riverpod_generator: ^2.6.4
```

Then run:
```bash
flutter pub get
```

---

## 🗂️ What's Included

### 1. HTTP Client
- `NetworkClient` interface
- `DioNetworkClient` implementation
- Interceptors (logging, API headers, etc.)
- Request/response handling

### 2. Connectivity
- `ConnectivityClient` interface
- `ConnectivityPlusClient` implementation
- Real-time connection status monitoring

### 3. Result Types
- `Result<T>` - Success/Failure wrapper
- `PageState<T>` - Loading/Success/Empty/Failure states
- Type-safe error handling

### 4. Data Source & Repository
- `DataSource` base class with network error handling
- `Repository` base class for domain layer

### 5. Exception Handling
- `NetworkException` - Connection/timeout errors
- `ServerException` - 4xx/5xx errors
- `ValidationException` - Input validation errors
- `UnauthorizedException` - 401 errors

### 6. Chunked Upload
- `ChunkedUploader` for large file uploads
- Progress tracking

---
## 🚀 Setup Instructions
**[Read SETUP Guide →](./SETUP.MD)**
