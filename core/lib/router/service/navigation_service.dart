import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../router_configs.dart';

/// Use this service to navigate between go routes
///
/// Example Usage:
///
/// Navigate to the Home route
/// NavigationService.navigateTo(HomeRoute(), params: {'id': '123'});
///
/// Push a new route (Details screen) onto the navigation stack
/// NavigationService.pushTo(DetailsRoute(), params: {'itemId': '456'});
///
/// Go back to the previous screen or home if the stack is empty
/// NavigationService.goBack();
///
/// Pop all routes and navigate to the Home screen
/// NavigationService.popAll();
///
/// Pop all routes and push a new route (reset stack and go to the Details screen)
/// NavigationService.popAllAndPush(DetailsRoute(), params: {'itemId': '789'});

abstract class NavigationService {
  /// Global navigator key - should be initialized by the app
  static GlobalKey<NavigatorState>? navigatorKey;

  /// Helper method to get the router from context
  static GoRouter? _getRouter() {
    final context = navigatorKey?.currentContext;
    if (context == null) return null;
    return GoRouter.of(context);
  }

  /// Navigates to a specific route by name and replaces the current route in the stack.
  static void navigateTo<T>(
    AppRoute route, {
    Map<String, String>? params,
    T? extra,
  }) {
    final router = _getRouter();
    if (router == null) return;

    try {
      router.goNamed(
        route.name,
        queryParameters: params ?? const <String, String>{},
        extra: extra,
      );
    } catch (_) {
      // Fallback: navigate by path (including query parameters if any).
      final location = Uri(
        path: route.path,
        queryParameters: params,
      ).toString();
      router.go(location, extra: extra);
    }
  }

  /// Similar to navigateTo, but it adds the route to the stack.
  static void pushTo<T>(
    AppRoute route, {
    Map<String, String>? params,
    T? extra,
  }) {
    final router = _getRouter();
    if (router == null) return;

    try {
      router.pushNamed(
        route.name,
        queryParameters: params ?? const <String, String>{},
        extra: extra,
      );
    } catch (_) {
      // Fallback: navigate by path (including query parameters if any).
      final location = Uri(
        path: route.path,
        queryParameters: params,
      ).toString();
      router.push(location, extra: extra);
    }
  }

  /// Pops the current route off the stack and navigates back
  static void goBack() {
    final router = _getRouter();
    if (router == null) return;

    if (router.canPop()) {
      router.pop();
    } else {
      router.go('/');
    }
  }

  // Pop all routes
  static void popAll() {
    final router = _getRouter();
    if (router == null) return;

    // Use GoRouter's `go` to reset the navigation stack to the home route
    while (router.canPop()) {
      router.pop();
    }
  }

  // Pop all routes and push to a new route, clearing the stack
  static void popAllAndPush<T>(
    AppRoute route, {
    Map<String, String>? params,
    T? extra,
  }) {
    popAll();
    navigateTo(route, params: params, extra: extra);
  }
}
