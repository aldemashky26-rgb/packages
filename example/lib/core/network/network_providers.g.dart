// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'network_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for Dio instance

@ProviderFor(dioClient)
const dioClientProvider = DioClientProvider._();

/// Provider for Dio instance

final class DioClientProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Provider for Dio instance
  const DioClientProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'dioClientProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$dioClientHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dioClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioClientHash() => r'ccfd823f8dbb40568268220de7ac2e931a256496';

/// Provider for logging interceptor

@ProviderFor(loggingInterceptor)
const loggingInterceptorProvider = LoggingInterceptorProvider._();

/// Provider for logging interceptor

final class LoggingInterceptorProvider extends $FunctionalProvider<
    LoggingInterceptor,
    LoggingInterceptor,
    LoggingInterceptor> with $Provider<LoggingInterceptor> {
  /// Provider for logging interceptor
  const LoggingInterceptorProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'loggingInterceptorProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$loggingInterceptorHash();

  @$internal
  @override
  $ProviderElement<LoggingInterceptor> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LoggingInterceptor create(Ref ref) {
    return loggingInterceptor(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoggingInterceptor value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LoggingInterceptor>(value),
    );
  }
}

String _$loggingInterceptorHash() =>
    r'118c4b4eb66ba9f74769836c8c6987d5817c775a';

/// Provider for API interceptor (adds auth headers, locale, etc.)

@ProviderFor(apiInterceptor)
const apiInterceptorProvider = ApiInterceptorProvider._();

/// Provider for API interceptor (adds auth headers, locale, etc.)

final class ApiInterceptorProvider
    extends $FunctionalProvider<ApiInterceptor, ApiInterceptor, ApiInterceptor>
    with $Provider<ApiInterceptor> {
  /// Provider for API interceptor (adds auth headers, locale, etc.)
  const ApiInterceptorProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'apiInterceptorProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$apiInterceptorHash();

  @$internal
  @override
  $ProviderElement<ApiInterceptor> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ApiInterceptor create(Ref ref) {
    return apiInterceptor(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiInterceptor value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApiInterceptor>(value),
    );
  }
}

String _$apiInterceptorHash() => r'e372f9da2a4c85821f1ea33c226186eeb59a237e';

/// Provider for network client

@ProviderFor(networkClient)
const networkClientProvider = NetworkClientProvider._();

/// Provider for network client

final class NetworkClientProvider
    extends $FunctionalProvider<NetworkClient, NetworkClient, NetworkClient>
    with $Provider<NetworkClient> {
  /// Provider for network client
  const NetworkClientProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'networkClientProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$networkClientHash();

  @$internal
  @override
  $ProviderElement<NetworkClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NetworkClient create(Ref ref) {
    return networkClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetworkClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetworkClient>(value),
    );
  }
}

String _$networkClientHash() => r'5d409fc812f8a210d8587d1f60237380eb664b4f';
