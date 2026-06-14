import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Dark theme color scheme implementation
class DarkColors implements AppColors {
  const DarkColors();

  // Primary colors
  @override
  Color get primary => AppColors.primaryLight;

  @override
  Color get onPrimary => AppColors.darkBase;

  @override
  Color get primaryContainer => const Color(0xFF2A4A5A);

  @override
  Color get onPrimaryContainer => const Color(0xFFE8F2FA);

  // Secondary colors
  @override
  Color get secondary => AppColors.secondaryDark;

  @override
  Color get onSecondary => Colors.white;

  @override
  Color get secondaryContainer => const Color(0xFF1E3A26);

  @override
  Color get onSecondaryContainer => const Color(0xFFB8E6C8);

  // Tertiary colors
  @override
  Color get tertiary => AppColors.tertiaryDark;

  @override
  Color get onTertiary => Colors.white;

  @override
  Color get tertiaryContainer => const Color(0xFF2A1F14);

  @override
  Color get onTertiaryContainer => const Color(0xFFFFD4B8);

  // Error colors
  @override
  Color get error => const Color(0xFFFFB4AB);

  @override
  Color get onError => const Color(0xFF690005);

  @override
  Color get errorContainer => const Color(0xFF93000A);

  @override
  Color get onErrorContainer => const Color(0xFFFFDAD6);

  // Surface colors
  @override
  Color get surface => AppColors.darkBase;

  @override
  Color get onSurface => AppColors.primaryLight;

  @override
  Color get onSurfaceVariant => const Color(0xFFC4C4C4);

  @override
  Color get surfaceVariant => const Color(0xFF2A2A2A);

  @override
  Color get onSurfaceVariantContainer => const Color(0xFFE0E0E0);

  // Background colors
  @override
  Color get background => AppColors.darkBase;

  @override
  Color get onBackground => AppColors.primaryLight;

  // Outline colors
  @override
  Color get outline => const Color(0xFF8E8E8E);

  @override
  Color get outlineVariant => const Color(0xFF404040);

  // Inverse colors
  @override
  Color get inverseSurface => AppColors.primaryLight;

  @override
  Color get onInverseSurface => AppColors.darkBase;

  @override
  Color get inversePrimary => AppColors.primaryLight;

  // Shadow
  @override
  Color get shadow => Colors.black;

  @override
  Color get scrim => Colors.black;
}
