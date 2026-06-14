import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Abstract route definition
abstract class AppRoute {
  String get path;
  String get name;
  Widget Function(BuildContext, GoRouterState) get builder;
  List<RouteBase> get routes => [];
  RouteAudience get audience => RouteAudience.any;

  GoRoute toGoRoute() {
    return GoRoute(path: path, name: name, builder: builder, routes: routes);
  }
}

// Abstract route with parameters
abstract class ParameterizedRoute extends AppRoute {
  dynamic extractParameters(GoRouterState state);
}

enum RouteAudience {
  /// No authentication required.
  any,

  /// Requires authentication, accessible only by normal users.
  userOnly,

  /// Requires authentication, accessible only by vendors.
  vendorOnly,
}

// Error handling abstractions
enum NavErrorType { notFound, authenticationRequired, unknown }

class NavException implements Exception {
  final NavErrorType type;
  final String message;
  final dynamic originalError;
  const NavException({
    this.type = NavErrorType.unknown,
    this.message = 'Naviagtion error occured',
    this.originalError,
  });
}
