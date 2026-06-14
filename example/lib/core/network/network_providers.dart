import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:network/network.dart';

// Import your auth provider (if you have one)
// import '../../features/auth/application/auth_provider.dart';

part 'network_providers.g.dart';

/// Provider for Dio instance
@Riverpod(keepAlive: true)
Dio dioClient(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: dotenv.env['API_BASE_URL'] ?? 'https://api.example.com',
      connectTimeout: Duration(
        milliseconds: int.parse(dotenv.env['API_TIMEOUT'] ?? '30000'),
      ),
      receiveTimeout: Duration(
        milliseconds: int.parse(dotenv.env['API_TIMEOUT'] ?? '30000'),
      ),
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
    // Get auth token from your auth provider
    tokenProvider: () async {
      // Example: Get token from auth provider
      // final authState = ref.read(authProvider);
      // return authState.token;
      return null; // TODO: Implement token retrieval
    },
    // Get locale from your locale provider
    // localeProvider: () async {
    //   // Example: Get locale from locale provider
    //   // final locale = ref.read(currentLocaleProvider).value;
    //   // return locale?.languageCode;
    //   return 'en'; // TODO: Implement locale retrieval
    // },
  );
}

/// Provider for network client
@Riverpod(keepAlive: true)
NetworkClient networkClient(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  final apiInterceptor = ref.watch(apiInterceptorProvider);
  final loggingInterceptor = ref.watch(loggingInterceptorProvider);
  dio.interceptors.addAll([apiInterceptor, loggingInterceptor]);
  return DioNetworkClient(dio: dio);
}
