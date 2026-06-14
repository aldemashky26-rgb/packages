import 'package:flutter/material.dart';

/// Abstract base class for app color palette following Material 3 design system
/// Implementations: LightColors and DarkColors
abstract class AppColors {
  // Base colors shared across themes
  static const Color primaryLight = Color.fromARGB(255, 221, 221, 221); // Light Grey (equivalent to Colors.grey.shade400)
  static const Color secondaryDark = Color.fromARGB(255, 105, 105, 105); // Dark Green
  static const Color tertiaryDark = Color(0xFF382318); // Dark Brown
  static const Color darkBase = Color(0xFF202020);
  static const Color darkBase2 = Color(0xFF2F2F2F); // Almost Black
  static const Color errorBase = Color(0xFFD32F2F);
  static const Color primaryBlue = Color(0xFF3CA6FF);
  static const Color primaryBlueLight = Color(0xFFDDEFFF);
  static const Color primaryBrown = Color(0xFF382318);
  // Primary colors
  Color get primary;
  Color get onPrimary;
  Color get primaryContainer;
  Color get onPrimaryContainer;

  // Secondary colors
  Color get secondary;
  Color get onSecondary;
  Color get secondaryContainer;
  Color get onSecondaryContainer;

  // Tertiary colors
  Color get tertiary;
  Color get onTertiary;
  Color get tertiaryContainer;
  Color get onTertiaryContainer;

  // Error colors
  Color get error;
  Color get onError;
  Color get errorContainer;
  Color get onErrorContainer;

  // Surface colors
  Color get surface;
  Color get onSurface;
  Color get onSurfaceVariant;
  Color get surfaceVariant;
  Color get onSurfaceVariantContainer;

  // Background colors
  Color get background;
  Color get onBackground;

  // Outline colors
  Color get outline;
  Color get outlineVariant;

  // Inverse colors
  Color get inverseSurface;
  Color get onInverseSurface;
  Color get inversePrimary;

  // Shadow
  Color get shadow;
  Color get scrim;
}
