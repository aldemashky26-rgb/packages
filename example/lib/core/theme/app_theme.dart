import 'package:flutter/material.dart';

import 'app_colors/dark_colors.dart';
import 'app_colors/light_colors.dart';
import 'app_radii.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

/// Main app theme configuration following Material 3 design system
///
/// This class provides access to light and dark theme configurations
/// that follow Material 3 design guidelines. It integrates with
/// AdaptiveTheme for automatic theme switching and persistence.
///
/// Usage:
/// ```dart
/// AdaptiveTheme(
///   light: AppTheme.light,
///   dark: AppTheme.dark,
///   initial: AdaptiveThemeMode.system,
///   builder: (light, dark) => MaterialApp(...),
/// )
/// ```
class AppTheme {
  AppTheme._();

  /// Light theme configuration
  /// Returns a complete Material 3 light theme with custom colors,
  /// typography, spacing, and radii
  static ThemeData get light {
    const colors = LightColors();
    final colorScheme = ColorScheme.light(
      // Primary colors
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      primaryContainer: colors.primaryContainer,
      onPrimaryContainer: colors.onPrimaryContainer,

      // Secondary colors
      secondary: colors.secondary,
      onSecondary: colors.onSecondary,
      secondaryContainer: colors.secondaryContainer,
      onSecondaryContainer: colors.onSecondaryContainer,

      // Tertiary colors
      tertiary: colors.tertiary,
      onTertiary: colors.onTertiary,
      tertiaryContainer: colors.tertiaryContainer,
      onTertiaryContainer: colors.onTertiaryContainer,

      // Error colors
      error: colors.error,
      onError: colors.onError,
      errorContainer: colors.errorContainer,
      onErrorContainer: colors.onErrorContainer,

      // Surface colors
      surface: colors.surface,
      onSurface: colors.onSurface,
      onSurfaceVariant: colors.onSurfaceVariant,
      surfaceContainerHighest: colors.surfaceVariant,

      // Outline colors
      outline: colors.outline,
      outlineVariant: colors.outlineVariant,

      // Inverse colors
      inverseSurface: colors.inverseSurface,
      onInverseSurface: colors.onInverseSurface,
      inversePrimary: colors.inversePrimary,

      // Shadow
      shadow: colors.shadow,
      scrim: colors.scrim,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: AppTypography.fontFamily,

      // Typography
      textTheme: AppTypography.lightTextTheme(colorScheme),

      // Scaffold
      scaffoldBackgroundColor: colors.background,

      // AppBar theme
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        elevation: 0,
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: colors.onSurface),
        titleTextStyle: AppTypography.lightTextTheme(colorScheme).titleLarge,
      ),

      // Card theme
      cardTheme: CardThemeData(
        color: colors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.light.md),
        ),
        surfaceTintColor: Colors.transparent,
      ),

      // Elevated button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          elevation: 0,
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.light.lg,
            vertical: AppSpacing.light.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.light.md),
          ),
          textStyle: AppTypography.lightTextTheme(colorScheme).labelLarge,
        ),
      ),

      // Filled button theme
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          elevation: 0,
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.light.lg,
            vertical: AppSpacing.light.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.light.md),
          ),
          textStyle: AppTypography.lightTextTheme(colorScheme).labelLarge,
        ),
      ),

      // Outlined button theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          side: BorderSide(color: colors.outline),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.light.lg,
            vertical: AppSpacing.light.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.light.md),
          ),
          textStyle: AppTypography.lightTextTheme(colorScheme).labelLarge,
        ),
      ),

      // Text button theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.light.md,
            vertical: AppSpacing.light.sm,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.light.sm),
          ),
          textStyle: AppTypography.lightTextTheme(colorScheme).labelLarge,
        ),
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.light.md),
          borderSide: BorderSide(color: colors.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.light.md),
          borderSide: BorderSide(color: colors.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.light.md),
          borderSide: BorderSide(color: colors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.light.md),
          borderSide: BorderSide(color: colors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.light.md),
          borderSide: BorderSide(color: colors.error, width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.light.md,
          vertical: AppSpacing.light.md,
        ),
      ),

      // Chip theme
      chipTheme: ChipThemeData(
        backgroundColor: colors.surfaceVariant,
        deleteIconColor: colors.onSurfaceVariant,
        disabledColor: colors.surfaceVariant.withValues(alpha: 0.38),
        selectedColor: colors.primaryContainer,
        secondarySelectedColor: colors.secondaryContainer,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.light.sm,
          vertical: AppSpacing.light.xs,
        ),
        labelStyle: AppTypography.lightTextTheme(colorScheme).labelMedium,
        secondaryLabelStyle: AppTypography.lightTextTheme(
          colorScheme,
        ).labelMedium,
        brightness: Brightness.light,
        elevation: 0,
        pressElevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.light.full),
        ),
      ),

      // Divider theme
      dividerTheme: DividerThemeData(
        color: colors.outlineVariant,
        thickness: 1,
        space: 1,
      ),

      // Custom theme extensions
      extensions: <ThemeExtension<dynamic>>[AppSpacing.light, AppRadii.light],
    );
  }

  /// Light theme configuration (alias for [light])
  /// Provided for backward compatibility
  static ThemeData get lightTheme => light;

  /// Dark theme configuration
  /// Returns a complete Material 3 dark theme with custom colors,
  /// typography, spacing, and radii
  static ThemeData get dark {
    const colors = DarkColors();
    final colorScheme = ColorScheme.dark(
      // Primary colors
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      primaryContainer: colors.primaryContainer,
      onPrimaryContainer: colors.onPrimaryContainer,

      // Secondary colors
      secondary: colors.secondary,
      onSecondary: colors.onSecondary,
      secondaryContainer: colors.secondaryContainer,
      onSecondaryContainer: colors.onSecondaryContainer,

      // Tertiary colors
      tertiary: colors.tertiary,
      onTertiary: colors.onTertiary,
      tertiaryContainer: colors.tertiaryContainer,
      onTertiaryContainer: colors.onTertiaryContainer,

      // Error colors
      error: colors.error,
      onError: colors.onError,
      errorContainer: colors.errorContainer,
      onErrorContainer: colors.onErrorContainer,

      // Surface colors
      surface: colors.surface,
      onSurface: colors.onSurface,
      onSurfaceVariant: colors.onSurfaceVariant,
      surfaceContainerHighest: colors.surfaceVariant,

      // Outline colors
      outline: colors.outline,
      outlineVariant: colors.outlineVariant,

      // Inverse colors
      inverseSurface: colors.inverseSurface,
      onInverseSurface: colors.onInverseSurface,
      inversePrimary: colors.inversePrimary,

      // Shadow
      shadow: colors.shadow,
      scrim: colors.scrim,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: AppTypography.fontFamily,

      // Typography
      textTheme: AppTypography.darkTextTheme(colorScheme),

      // Scaffold
      scaffoldBackgroundColor: colors.background,

      // AppBar theme
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        elevation: 0,
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: colors.onSurface),
        titleTextStyle: AppTypography.darkTextTheme(colorScheme).titleLarge,
      ),

      // Card theme
      cardTheme: CardThemeData(
        color: colors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.dark.md),
        ),
        surfaceTintColor: Colors.transparent,
      ),

      // Elevated button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          elevation: 0,
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.dark.lg,
            vertical: AppSpacing.dark.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.dark.md),
          ),
          textStyle: AppTypography.darkTextTheme(colorScheme).labelLarge,
        ),
      ),

      // Filled button theme
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          elevation: 0,
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.dark.lg,
            vertical: AppSpacing.dark.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.dark.md),
          ),
          textStyle: AppTypography.darkTextTheme(colorScheme).labelLarge,
        ),
      ),

      // Outlined button theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          side: BorderSide(color: colors.outline),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.dark.lg,
            vertical: AppSpacing.dark.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.dark.md),
          ),
          textStyle: AppTypography.darkTextTheme(colorScheme).labelLarge,
        ),
      ),

      // Text button theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.dark.md,
            vertical: AppSpacing.dark.sm,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.dark.sm),
          ),
          textStyle: AppTypography.darkTextTheme(colorScheme).labelLarge,
        ),
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.dark.md),
          borderSide: BorderSide(color: colors.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.dark.md),
          borderSide: BorderSide(color: colors.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.dark.md),
          borderSide: BorderSide(color: colors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.dark.md),
          borderSide: BorderSide(color: colors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.dark.md),
          borderSide: BorderSide(color: colors.error, width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.dark.md,
          vertical: AppSpacing.dark.md,
        ),
      ),

      // Chip theme
      chipTheme: ChipThemeData(
        backgroundColor: colors.surfaceVariant,
        deleteIconColor: colors.onSurfaceVariant,
        disabledColor: colors.surfaceVariant.withValues(alpha: 0.38),
        selectedColor: colors.primaryContainer,
        secondarySelectedColor: colors.secondaryContainer,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.dark.sm,
          vertical: AppSpacing.dark.xs,
        ),
        labelStyle: AppTypography.darkTextTheme(colorScheme).labelMedium,
        secondaryLabelStyle: AppTypography.darkTextTheme(
          colorScheme,
        ).labelMedium,
        brightness: Brightness.dark,
        elevation: 0,
        pressElevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.dark.full),
        ),
      ),

      // Divider theme
      dividerTheme: DividerThemeData(
        color: colors.outlineVariant,
        thickness: 1,
        space: 1,
      ),

      // Custom theme extensions
      extensions: <ThemeExtension<dynamic>>[AppSpacing.dark, AppRadii.dark],
    );
  }

  /// Dark theme configuration (alias for [dark])
  /// Provided for backward compatibility
  static ThemeData get darkTheme => dark;

  /// Get theme based on brightness
  /// Returns light theme for [Brightness.light], dark theme for [Brightness.dark]
  static ThemeData fromBrightness(Brightness brightness) {
    return brightness == Brightness.light ? light : dark;
  }

  /// Get theme based on boolean flag
  /// Returns dark theme if [isDark] is true, light theme otherwise
  static ThemeData fromBool(bool isDark) {
    return isDark ? dark : light;
  }
}
