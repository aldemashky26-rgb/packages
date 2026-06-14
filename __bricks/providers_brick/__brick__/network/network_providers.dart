import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:network/network.dart';

// TODO: Uncomment if using flutter_dotenv for environment variables
// import 'package:flutter_dotenv/flutter_dotenv.dart';

// TODO: Import your auth provider if you have authentication
// import '../../features/auth/application/auth_provider.dart';

// TODO: Import your locale provider if you have localization
// import '../localization/localization_providers.dart';

part 'network_providers.g.dart';

/// Provider for Dio instance
@Riverpod(keepAlive: true)
Dio dioClient(Ref ref) {
  // TODO: Configure base URL and timeouts
  final dio = Dio(
    BaseOptions(
      // TODO: Replace with your API base URL
      // Using dotenv: dotenv.env['API_BASE_URL'] ?? 'https://api.example.com'
      baseUrl: 'https://api.example.com',
      
      // TODO: Configure timeouts (in milliseconds)
      connectTimeout: const Duration(milliseconds: 30000),
      receiveTimeout: const Duration(milliseconds: 30000),
      
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  return dio;
}

/// Provider for logging interceptor
@riverpod
LoggingInterceptor loggingInterceptor(Ref ref) {
  return LoggingInterceptor();
}

/// Provider for API interceptor (adds auth headers, locale, etc.)
@riverpod
ApiInterceptor apiInterceptor(Ref ref) {
  return ApiInterceptor(
    // TODO: Get auth token from your auth provider
    tokenGetter: () async {
      // Example: Get token from auth provider
      // final authState = ref.read(authProvider);
      // return authState.token;
      return null; // TODO: Implement token retrieval
    },
    
    // TODO: Get locale from your locale provider
    localeGetter: () async {
      // Example: Get locale from locale provider
      // final locale = ref.read(currentLocaleProvider).value;
      // return locale?.languageCode;
      return 'en'; // TODO: Implement locale retrieval
    },
  );
}

/// Provider for network client
@Riverpod(keepAlive: true)
NetworkClient networkClient(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  final apiInterceptor = ref.watch(apiInterceptorProvider);
  final loggingInterceptor = ref.watch(loggingInterceptorProvider);

  return DioNetworkClient(
    dio,
    [
      apiInterceptor,
      loggingInterceptor,
    ],
  );
}
