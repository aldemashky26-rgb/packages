import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:core/core.dart';

// Import generated routes file (will be created by build_runner)
import 'routes/app_routes.g.dart';

part 'app_router.g.dart';

/// Global navigator key for the app
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// Provider for navigation observers
@Riverpod(keepAlive: true)
List<NavigatorObserver> navigatorObservers(Ref ref) {
  return [
    MyNavigatorObserver(), // From core package
    // TODO: Add your custom observers here (Analytics, etc.)
  ];
}

/// Provider for error handler
@Riverpod(keepAlive: true)
NavExceptionHandler navErrorHandler(Ref ref) {
  return NavExceptionHandler(); // From core package
}

/// Provider for error screen builder
@Riverpod(keepAlive: true)
RouterErrorBuilder errorScreenBuilder(Ref ref) {
  return const RouterErrorBuilder(); // From core package
  // TODO: Return custom implementation if needed
}

/// Main router provider
@Riverpod(keepAlive: true)
GoRouter router(RouterRef ref) {
  final errorHandler = ref.watch(navErrorHandlerProvider);
  final observers = ref.watch(navigatorObserversProvider);
  final errorBuilder = ref.watch(errorScreenBuilderProvider);

  return GoRouter(
    initialLocation: '/',
    navigatorKey: navigatorKey,
    debugLogDiagnostics: true,
    routes: RouteHelper().toGoRoutes(appRoutes), // appRoutes from generated file
    errorBuilder: (context, state) =>
        errorBuilder.buildErrorScreen(context, state, errorHandler),
    redirect: (context, state) => _handleRedirect(context, state, ref),
    observers: observers,
  );
}

/// Redirect logic - customize for your authentication needs
String? _handleRedirect(BuildContext context, GoRouterState state, RouterRef ref) {
  final location = state.uri.path;

  // Allow root path
  if (location == '/' || location.isEmpty) {
    return null;
  }

  // TODO: Add your authentication logic
  // Example:
  // final authState = ref.read(authProvider);
  // if (!authState.isLoggedIn && location != '/sign-in') {
  //   return '/sign-in';
  // }
  //
  // Check route audience
  // final route = RouteHelper().getRouteByPath(location, appRoutes);
  // if (route != null) {
  //   switch (route.audience) {
  //     case RouteAudience.userOnly:
  //       if (!authState.isUser) return '/unauthorized';
  //     case RouteAudience.vendorOnly:
  //       if (!authState.isVendor) return '/unauthorized';
  //     case RouteAudience.any:
  //       break;
  //   }
  // }

  return null; // Allow navigation
}
