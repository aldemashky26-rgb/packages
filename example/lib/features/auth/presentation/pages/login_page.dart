import 'package:core/router/annotation.dart';
import 'package:flutter/material.dart';

@RouteAnnotation(path: '/login', name: 'login')
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Login Page'),
      ),
    );
  }
}
