import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:example/core/router/app_router.dart';
import 'package:example/core/theme/app_theme.dart';
import 'package:example/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../localizations/providers/locale_providers.dart';

/// Main app widget with AdaptiveTheme integration
/// Manages theme switching, localization, and routing
class MyApp extends ConsumerStatefulWidget {
  const MyApp({this.savedThemeMode, super.key});

  final AdaptiveThemeMode? savedThemeMode;

  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  Widget build(BuildContext context) {
    final currentLocale = ref.watch(localeControllerProvider);
    final router = ref.read(routerProvider);
    return AdaptiveTheme(
      // Use AppTheme for light and dark themes
      light: AppTheme.light,
      dark: AppTheme.dark,

      // Initial theme mode from saved preference or system default
      // AdaptiveTheme automatically persists theme changes
      initial: widget.savedThemeMode ?? AdaptiveThemeMode.light,

      // Builder that receives the resolved light and dark themes
      // AdaptiveTheme handles theme switching automatically
      builder: (light, dark) => MaterialApp.router(
        scaffoldMessengerKey: MyApp.scaffoldMessengerKey,
        title: 'My App',
        debugShowCheckedModeBanner: false,

        // Theme - managed by AdaptiveTheme
        // AdaptiveTheme automatically selects the correct theme based on mode
        theme: light,
        darkTheme: dark,

        // Localization
        locale: currentLocale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],

        // Routing
        routerConfig: router,

        // Builder for additional wrappers
        builder: (context, child) => child ?? const SizedBox.shrink(),
      ),
    );
  }
}
