import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:core/core.dart'; // Import router_configs from core package
import 'package:example/features/auth/presentation/pages/login_page.dart';     

class LoginPageRoute implements AppRoute {
  @override
  String get path => '/login';

  @override
  String get name => 'login';

  @override
  Widget Function(BuildContext, GoRouterState) get builder => 
    (context, state) => const LoginPage();

  @override
  List<GoRoute> get routes => [];

  @override
  RouteAudience get audience => RouteAudience.any;

  @override
  GoRoute toGoRoute() {
    return GoRoute(
      path: path, 
      name: name, 
      builder: builder, 
      routes: routes
    );
  }
}