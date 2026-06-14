# Network Providers Setup

This folder is reserved for app-level network providers. The `network` package does not include app-specific providers because they depend on:

- App-specific environment configuration (`flutter_dotenv`)
- App-specific authentication providers
- App-specific localization providers

## Setup at App Level

Create your network providers that implement the network feature in your app (e.g., `lib/core/network/network_providers.dart`):

```dart
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:network/network.dart';

// Import your app-specific providers
import '../auth/auth_providers.dart'; // Your auth provider
import '../localization/locale_provider.dart'; // Your locale provider

part 'network_providers.g.dart';

/// Provider for the base Dio client instance
@Riverpod(keepAlive: true)
Dio dioClient(Ref ref) {
  String baseUrl = dotenv.env['API_BASE_URL'] ?? 'https://api.example.com';

  return Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
    ),
  );
}

/// Provider for LoggingInterceptor
@Riverpod(keepAlive: true)
LoggingInterceptor loggingInterceptor(Ref ref) {
  return LoggingInterceptor();
}

/// Provider for ApiInterceptor with app-specific token and locale providers
@Riverpod(keepAlive: true)
ApiInterceptor apiInterceptor(Ref ref) {
  final authProvider = ref.watch(authTokenProvider); // Your app's auth provider
  final localeProvider = ref.watch(localeProvider); // Your app's locale provider
  
  return ApiInterceptor(
    tokenProvider: () async => await authProvider.getAccessToken(),
    languageProvider: () => localeProvider.languageCode,
  );
}

/// Provider for NetWworkClient (Implementation using DioNetworkClient)
@Riverpod(keepAlive: true)
NetworkClient networkClient(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  final apiInterceptor = ref.watch(apiInterceptorProvider);
  final loggingInterceptor = ref.watch(loggingInterceptorProvider);

  // Register interceptors
  dio.interceptors.addAll([apiInterceptor, loggingInterceptor]);

  return DioNetworkClient(dio: dio);
}
```

