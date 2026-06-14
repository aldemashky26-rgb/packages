// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connectivity_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for connectivity plugin instance

@ProviderFor(connectivity)
const connectivityProvider = ConnectivityProvider._();

/// Provider for connectivity plugin instance

final class ConnectivityProvider
    extends $FunctionalProvider<Connectivity, Connectivity, Connectivity>
    with $Provider<Connectivity> {
  /// Provider for connectivity plugin instance
  const ConnectivityProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'connectivityProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$connectivityHash();

  @$internal
  @override
  $ProviderElement<Connectivity> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Connectivity create(Ref ref) {
    return connectivity(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Connectivity value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Connectivity>(value),
    );
  }
}

String _$connectivityHash() => r'15246627d0ae599bcd01382c80d3d25b9e9b4e18';

/// Provider for connectivity client

@ProviderFor(connectivityClient)
const connectivityClientProvider = ConnectivityClientProvider._();

/// Provider for connectivity client

final class ConnectivityClientProvider extends $FunctionalProvider<
    ConnectivityClient,
    ConnectivityClient,
    ConnectivityClient> with $Provider<ConnectivityClient> {
  /// Provider for connectivity client
  const ConnectivityClientProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'connectivityClientProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$connectivityClientHash();

  @$internal
  @override
  $ProviderElement<ConnectivityClient> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ConnectivityClient create(Ref ref) {
    return connectivityClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConnectivityClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConnectivityClient>(value),
    );
  }
}

String _$connectivityClientHash() =>
    r'bbe98af7c114e60c53cbd3be8ac175ba57e6c087';
