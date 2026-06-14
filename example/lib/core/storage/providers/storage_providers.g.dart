// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storage_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for SharedPreferences instance
/// Must be initialized before app starts (SharedPreferences.getInstance() is async)

@ProviderFor(sharedPreferences)
const sharedPreferencesProvider = SharedPreferencesProvider._();

/// Provider for SharedPreferences instance
/// Must be initialized before app starts (SharedPreferences.getInstance() is async)

final class SharedPreferencesProvider extends $FunctionalProvider<
    SharedPreferences,
    SharedPreferences,
    SharedPreferences> with $Provider<SharedPreferences> {
  /// Provider for SharedPreferences instance
  /// Must be initialized before app starts (SharedPreferences.getInstance() is async)
  const SharedPreferencesProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'sharedPreferencesProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'1c2dd1a84771b17e16cc7c9461dd6736a2a28921';

/// Provider for FlutterSecureStorage instance

@ProviderFor(flutterSecureStorage)
const flutterSecureStorageProvider = FlutterSecureStorageProvider._();

/// Provider for FlutterSecureStorage instance

final class FlutterSecureStorageProvider extends $FunctionalProvider<
    FlutterSecureStorage,
    FlutterSecureStorage,
    FlutterSecureStorage> with $Provider<FlutterSecureStorage> {
  /// Provider for FlutterSecureStorage instance
  const FlutterSecureStorageProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'flutterSecureStorageProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$flutterSecureStorageHash();

  @$internal
  @override
  $ProviderElement<FlutterSecureStorage> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FlutterSecureStorage create(Ref ref) {
    return flutterSecureStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlutterSecureStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlutterSecureStorage>(value),
    );
  }
}

String _$flutterSecureStorageHash() =>
    r'74fc6ea2bb3b1f668a5f3e4f549614146c526484';

/// Provider for SharedPreferencesStorageClient

@ProviderFor(sharedPreferencesStorageClient)
const sharedPreferencesStorageClientProvider =
    SharedPreferencesStorageClientProvider._();

/// Provider for SharedPreferencesStorageClient

final class SharedPreferencesStorageClientProvider extends $FunctionalProvider<
        SharedPreferencesStorageClient,
        SharedPreferencesStorageClient,
        SharedPreferencesStorageClient>
    with $Provider<SharedPreferencesStorageClient> {
  /// Provider for SharedPreferencesStorageClient
  const SharedPreferencesStorageClientProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'sharedPreferencesStorageClientProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesStorageClientHash();

  @$internal
  @override
  $ProviderElement<SharedPreferencesStorageClient> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SharedPreferencesStorageClient create(Ref ref) {
    return sharedPreferencesStorageClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferencesStorageClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<SharedPreferencesStorageClient>(value),
    );
  }
}

String _$sharedPreferencesStorageClientHash() =>
    r'0ff9b6f1de19fe917c1fd93ea1d7e2bc249206e7';

/// Provider for SecureStorageClient

@ProviderFor(secureStorageClient)
const secureStorageClientProvider = SecureStorageClientProvider._();

/// Provider for SecureStorageClient

final class SecureStorageClientProvider extends $FunctionalProvider<
    SecureStorageClient,
    SecureStorageClient,
    SecureStorageClient> with $Provider<SecureStorageClient> {
  /// Provider for SecureStorageClient
  const SecureStorageClientProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'secureStorageClientProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$secureStorageClientHash();

  @$internal
  @override
  $ProviderElement<SecureStorageClient> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SecureStorageClient create(Ref ref) {
    return secureStorageClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SecureStorageClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SecureStorageClient>(value),
    );
  }
}

String _$secureStorageClientHash() =>
    r'14b180c9a2518ac449d218e26424ab130a1c1680';
