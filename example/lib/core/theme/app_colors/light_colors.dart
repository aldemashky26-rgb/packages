import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Light theme color scheme implementation
class LightColors implements AppColors {
  const LightColors();

  // Primary colors
  @override
  Color get primary => AppColors.primaryLight;

  @override
  Color get onPrimary => AppColors.darkBase;

  @override
  Color get primaryContainer => const Color(0xFFE8F2FA);

  @override
  Color get onPrimaryContainer => const Color(0xFF1A2A35);

  // Secondary colors
  @override
  Color get secondary => AppColors.secondaryDark;

  @override
  Color get onSecondary => Colors.white;

  @override
  Color get secondaryContainer => const Color(0xFF3A5A42);

  @override
  Color get onSecondaryContainer => Colors.white;

  // Tertiary colors
  @override
  Color get tertiary => AppColors.tertiaryDark;

  @override
  Color get onTertiary => Colors.white;

  @override
  Color get tertiaryContainer => const Color(0xFF4A3A2A);

  @override
  Color get onTertiaryContainer => Colors.white;

  // Error colors
  @override
  Color get error => AppColors.errorBase;

  @override
  Color get onError => Colors.white;

  @override
  Color get errorContainer => const Color(0xFFFFDAD6);

  @override
  Color get onErrorContainer => const Color(0xFF410002);

  // Surface colors
  @override
  Color get surface => Colors.white;

  @override
  Color get onSurface => AppColors.darkBase;

  @override
  Color get onSurfaceVariant => const Color(0xFF424242);

  @override
  Color get surfaceVariant => const Color(0xFFF5F5F5);

  @override
  Color get onSurfaceVariantContainer => const Color(0xFF1C1C1C);

  // Background colors
  @override
  Color get background => Colors.white;

  @override
  Color get onBackground => AppColors.darkBase;

  // Outline colors
  @override
  Color get outline => const Color(0xFF757575);

  @override
  Color get outlineVariant => const Color(0xFFE0E0E0);

  // Inverse colors
  @override
  Color get inverseSurface => AppColors.darkBase;

  @override
  Color get onInverseSurface => AppColors.primaryLight;

  @override
  Color get inversePrimary => AppColors.primaryLight;

  // Shadow
  @override
  Color get shadow => Colors.black;

  @override
  Color get scrim => Colors.black;
}

