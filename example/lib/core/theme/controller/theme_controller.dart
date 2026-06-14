import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_controller.g.dart';

/// Controller for managing theme state
/// Works with AdaptiveTheme to handle theme switching and persistence
@Riverpod(keepAlive: true)
class ThemeController extends _$ThemeController {
  @override
  AdaptiveThemeMode build() {
    // Initialize with system mode by default
    // Will be updated by initialize() method
    return AdaptiveThemeMode.system;
  }

  /// Initialize theme controller with saved theme mode
  Future<void> initialize() async {
    state = AdaptiveThemeMode.system;
  }

  /// Set theme to light mode
  void setLightMode(BuildContext context) {
    AdaptiveTheme.of(context).setLight();
    state = AdaptiveThemeMode.light;
  }

  /// Set theme to dark mode
  void setDarkMode(BuildContext context) {
    AdaptiveTheme.of(context).setDark();
    state = AdaptiveThemeMode.dark;
  }

  /// Set theme to system mode (follows device theme)
  void setSystemMode(BuildContext context) {
    AdaptiveTheme.of(context).setSystem();
    state = AdaptiveThemeMode.system;
  }

  /// Toggle between light and dark mode
  /// If system mode is active, switches to light mode
  void toggleTheme(BuildContext context) {
    if (state == AdaptiveThemeMode.light) {
      setDarkMode(context);
    } else if (state == AdaptiveThemeMode.dark) {
      setLightMode(context);
    } else {
      // If system mode, switch to light
      setLightMode(context);
    }
  }

  /// Check if current theme is dark
  bool isDarkMode(BuildContext context) {
    return AdaptiveTheme.of(context).mode.isDark;
  }

  /// Check if current theme is light
  bool isLightMode(BuildContext context) {
    return AdaptiveTheme.of(context).mode.isLight;
  }

  /// Check if current theme follows system
  bool isSystemMode() {
    return state == AdaptiveThemeMode.system;
  }
}
