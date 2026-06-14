// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Controller for managing theme state
/// Works with AdaptiveTheme to handle theme switching and persistence

@ProviderFor(ThemeController)
const themeControllerProvider = ThemeControllerProvider._();

/// Controller for managing theme state
/// Works with AdaptiveTheme to handle theme switching and persistence
final class ThemeControllerProvider
    extends $NotifierProvider<ThemeController, AdaptiveThemeMode> {
  /// Controller for managing theme state
  /// Works with AdaptiveTheme to handle theme switching and persistence
  const ThemeControllerProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'themeControllerProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$themeControllerHash();

  @$internal
  @override
  ThemeController create() => ThemeController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdaptiveThemeMode value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdaptiveThemeMode>(value),
    );
  }
}

String _$themeControllerHash() => r'5d2540128ad7401b2e3db57edbdbaf3ddbbb7f40';

/// Controller for managing theme state
/// Works with AdaptiveTheme to handle theme switching and persistence

abstract class _$ThemeController extends $Notifier<AdaptiveThemeMode> {
  AdaptiveThemeMode build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AdaptiveThemeMode, AdaptiveThemeMode>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AdaptiveThemeMode, AdaptiveThemeMode>,
        AdaptiveThemeMode,
        Object?,
        Object?>;
    element.handleValue(ref, created);
  }
}
