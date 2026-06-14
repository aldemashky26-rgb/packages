import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'error_handler.dart';
import 'router_configs.dart';

/// Helper class for building router error screens
class RouterErrorBuilder {
  const RouterErrorBuilder();

  /// Default error builder that can be used in GoRouter
  Widget buildErrorScreen(
    BuildContext context,
    GoRouterState state,
    NavExceptionHandler errorHandler,
  ) {
    final error = state.error;
    final type = error == null
        ? NavErrorType.notFound
        : errorHandler.determineErrorType(error);

    switch (type) {
      case NavErrorType.authenticationRequired:
        return RouterErrorScreen(
          title: 'Sign in required',
          message: 'Please sign in to continue.',
          primaryActionLabel: 'Go to sign in',
          onPrimaryAction: () => context.go('/sign-in'),
          secondaryActionLabel: 'Go home',
          onSecondaryAction: () => context.go('/'),
          error: error,
        );
      case NavErrorType.notFound:
        return RouterErrorScreen(
          title: 'Page Not Found',
          message: '404 - Page Not Found',
          primaryActionLabel: 'Go home',
          onPrimaryAction: () => context.go('/'),
          error: error,
        );
      case NavErrorType.unknown:
        return RouterErrorScreen(
          title: 'Something went wrong',
          message: 'An unexpected navigation error occurred.',
          primaryActionLabel: 'Go home',
          onPrimaryAction: () => context.go('/'),
          error: error,
        );
    }
  }
}

/// Helper class for route utilities
class RouteHelper {
  const RouteHelper();

  /// Find a route by path from a list of routes
  AppRoute? getRouteByPath(String path, List<AppRoute> routes) {
    if (path.isEmpty) return null;
    final normalizedPath = path.startsWith('/') ? path : '/$path';

    for (final route in routes) {
      if (route.path == normalizedPath) {
        return route;
      }
    }

    // Fallback: try matching by last segment if direct match fails
    final pathLast = normalizedPath.split('/').last;
    for (final route in routes) {
      if (route.path.split('/').last == pathLast) {
        return route;
      }
    }

    return null;
  }

  /// Convert a list of AppRoute to GoRoute list
  List<GoRoute> toGoRoutes(List<AppRoute> routes) {
    return routes.map((route) => route.toGoRoute()).toList();
  }
}

/// Default error screen widget
class RouterErrorScreen extends StatelessWidget {
  const RouterErrorScreen({
    required this.title,
    required this.message,
    required this.primaryActionLabel,
    required this.onPrimaryAction,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.error,
    super.key,
  });

  final String title;
  final String message;
  final String primaryActionLabel;
  final VoidCallback onPrimaryAction;
  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryAction;
  final Object? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              if (error != null) ...[
                const SizedBox(height: 12),
                Text(
                  error.toString(),
                  textAlign: TextAlign.center,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.black54),
                ),
              ],
              const SizedBox(height: 20),
              FilledButton(
                onPressed: onPrimaryAction,
                child: Text(primaryActionLabel),
              ),
              if (secondaryActionLabel != null &&
                  onSecondaryAction != null) ...[
                const SizedBox(height: 8),
                TextButton(
                  onPressed: onSecondaryAction,
                  child: Text(secondaryActionLabel!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
