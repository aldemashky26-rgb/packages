// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_router.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for navigation observers

@ProviderFor(navigatorObservers)
const navigatorObserversProvider = NavigatorObserversProvider._();

/// Provider for navigation observers

final class NavigatorObserversProvider extends $FunctionalProvider<
    List<NavigatorObserver>,
    List<NavigatorObserver>,
    List<NavigatorObserver>> with $Provider<List<NavigatorObserver>> {
  /// Provider for navigation observers
  const NavigatorObserversProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'navigatorObserversProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$navigatorObserversHash();

  @$internal
  @override
  $ProviderElement<List<NavigatorObserver>> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<NavigatorObserver> create(Ref ref) {
    return navigatorObservers(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<NavigatorObserver> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<NavigatorObserver>>(value),
    );
  }
}

String _$navigatorObserversHash() =>
    r'0d083cc4f4cb3c2f6e4f2a7461d195cd7b728e95';

/// Provider for error handler

@ProviderFor(navErrorHandler)
const navErrorHandlerProvider = NavErrorHandlerProvider._();

/// Provider for error handler

final class NavErrorHandlerProvider extends $FunctionalProvider<
    NavExceptionHandler,
    NavExceptionHandler,
    NavExceptionHandler> with $Provider<NavExceptionHandler> {
  /// Provider for error handler
  const NavErrorHandlerProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'navErrorHandlerProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$navErrorHandlerHash();

  @$internal
  @override
  $ProviderElement<NavExceptionHandler> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NavExceptionHandler create(Ref ref) {
    return navErrorHandler(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NavExceptionHandler value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NavExceptionHandler>(value),
    );
  }
}

String _$navErrorHandlerHash() => r'62757385f113f3c04d6e6badd1bdae3c297348f5';

/// Provider for error builder

@ProviderFor(errorBuilder)
const errorBuilderProvider = ErrorBuilderProvider._();

/// Provider for error builder

final class ErrorBuilderProvider extends $FunctionalProvider<RouterErrorBuilder,
    RouterErrorBuilder, RouterErrorBuilder> with $Provider<RouterErrorBuilder> {
  /// Provider for error builder
  const ErrorBuilderProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'errorBuilderProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$errorBuilderHash();

  @$internal
  @override
  $ProviderElement<RouterErrorBuilder> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RouterErrorBuilder create(Ref ref) {
    return errorBuilder(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RouterErrorBuilder value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RouterErrorBuilder>(value),
    );
  }
}

String _$errorBuilderHash() => r'd6be4462989b0f4b7742cee03e19d2827396268a';

/// Main router provider

@ProviderFor(router)
const routerProvider = RouterProvider._();

/// Main router provider

final class RouterProvider
    extends $FunctionalProvider<GoRouter, GoRouter, GoRouter>
    with $Provider<GoRouter> {
  /// Main router provider
  const RouterProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'routerProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$routerHash();

  @$internal
  @override
  $ProviderElement<GoRouter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoRouter create(Ref ref) {
    return router(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoRouter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoRouter>(value),
    );
  }
}

String _$routerHash() => r'8c0d12252090351d659f43776375f2e221114c68';
