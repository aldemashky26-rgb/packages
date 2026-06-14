// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'locale_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for LocaleManager

@ProviderFor(localeManager)
const localeManagerProvider = LocaleManagerProvider._();

/// Provider for LocaleManager

final class LocaleManagerProvider
    extends $FunctionalProvider<LocaleManager, LocaleManager, LocaleManager>
    with $Provider<LocaleManager> {
  /// Provider for LocaleManager
  const LocaleManagerProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'localeManagerProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$localeManagerHash();

  @$internal
  @override
  $ProviderElement<LocaleManager> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LocaleManager create(Ref ref) {
    return localeManager(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocaleManager value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocaleManager>(value),
    );
  }
}

String _$localeManagerHash() => r'387cb41c00e917918c1368548583d5295805ff18';

/// Provider for LocaleService

@ProviderFor(localeService)
const localeServiceProvider = LocaleServiceProvider._();

/// Provider for LocaleService

final class LocaleServiceProvider
    extends $FunctionalProvider<LocaleService, LocaleService, LocaleService>
    with $Provider<LocaleService> {
  /// Provider for LocaleService
  const LocaleServiceProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'localeServiceProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$localeServiceHash();

  @$internal
  @override
  $ProviderElement<LocaleService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LocaleService create(Ref ref) {
    return localeService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocaleService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocaleService>(value),
    );
  }
}

String _$localeServiceHash() => r'c3b47579c5e317837886b3dcec7d50e186f44073';

/// Locale Controller - manages the current locale state

@ProviderFor(LocaleController)
const localeControllerProvider = LocaleControllerProvider._();

/// Locale Controller - manages the current locale state
final class LocaleControllerProvider
    extends $NotifierProvider<LocaleController, Locale> {
  /// Locale Controller - manages the current locale state
  const LocaleControllerProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'localeControllerProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$localeControllerHash();

  @$internal
  @override
  LocaleController create() => LocaleController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Locale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Locale>(value),
    );
  }
}

String _$localeControllerHash() => r'92d293ac2a646792218b161df118fae1f74e0a12';

/// Locale Controller - manages the current locale state

abstract class _$LocaleController extends $Notifier<Locale> {
  Locale build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Locale, Locale>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<Locale, Locale>, Locale, Object?, Object?>;
    element.handleValue(ref, created);
  }
}
