# Router - App-Level Implementation Guide

## Why Providers Are App-Level

The `core` package provides **router infrastructure** (route generation, navigation service, error handling), create your riverpod providers in the app. 

## What the Package Provides

### 1. **Route Generation** (`@RouteAnnotation`)
```dart
@RouteAnnotation(path: '/home', name: 'home')
class HomePage extends StatelessWidget {
  // ...
}
```
Generates: `home_page.route.dart` and updates `app_routes.g.dart`

### 2. **Router Abstractions** (`router_configs.dart`)
- `AppRoute` - Base route interface
- `ParameterizedRoute` - Routes with parameters
- `RouteAudience` - Access control enum
- `NavException` - Navigation errors

### 3. **Navigation Service** (`navigation_service.dart`)
```dart
NavigationService.navigateTo(HomeRoute());
NavigationService.pushTo(DetailsRoute(), params: {'id': '123'});
NavigationService.goBack();
```

### 4. **Helper Classes**
- `RouterErrorBuilder` - Build error screens
- `RouteHelper` - Route utilities
- `NavExceptionHandler` - Error type detection
- `MyNavigatorObserver` - Navigation logging

## What Your App Provides

### Step 1: Create `app_router.dart` in your app

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:core/core.dart'; // Import core package

part 'app_router.g.dart';

/// Global navigator key for the app
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// Provider for navigation observers
@Riverpod(keepAlive: true)
List<NavigatorObserver> navigatorObservers(Ref ref) {
  return [
    MyNavigatorObserver(), // From core package
    // Add your custom observers here (analytics, etc.)
  ];
}

/// Provider for error handler
@Riverpod(keepAlive: true)
NavExceptionHandler navErrorHandler(Ref ref) {
  return NavExceptionHandler(); // From core package
}

/// Provider for error builder
@Riverpod(keepAlive: true)
RouterErrorBuilder errorBuilder(Ref ref) {
  return const RouterErrorBuilder(); // From core package
}

/// Main router provider
@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final errorHandler = ref.watch(navErrorHandlerProvider);
  final observers = ref.watch(navigatorObserversProvider);
  final errorBuilder = ref.watch(errorBuilderProvider);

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

/// Redirect logic - customize for your app
String? _handleRedirect(BuildContext context, GoRouterState state, Ref ref) {
  final location = state.uri.path;

  // Allow root path (splash/home)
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
```

### Step 2: Initialize NavigationService

In your app's main initialization (e.g., `main.dart` or app widget):

```dart
void main() {
  // Initialize the navigation service with your navigator key
  NavigationService.navigatorKey = navigatorKey;
  
  runApp(
    ProviderScope(
      child: MyApp(),
    ),
  );
}
```

### Step 3: Use Router in MaterialApp

```dart
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      routerConfig: router,
      title: 'Your App',
      theme: ThemeData(/* ... */),
    );
  }
}
```

### Step 4: Run Code Generation

```bash
# Generate route files + riverpod providers
dart run build_runner build --delete-conflicting-outputs
```

## Usage Examples

### 1. Navigate Between Routes

```dart
// In your widgets
NavigationService.navigateTo(HomeRoute());
NavigationService.pushTo(DetailsRoute(), params: {'id': '123'});
NavigationService.goBack();
NavigationService.popAll();
NavigationService.popAllAndPush(LoginRoute());
```

### 2. Create Routes with `@RouteAnnotation`

```dart
// lib/features/home/presentation/pages/home_page.dart
@RouteAnnotation(path: '/home', name: 'home')
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => NavigationService.pushTo(DetailsRoute()),
          child: const Text('Go to Details'),
        ),
      ),
    );
  }
}
```

### 3. Routes with Parameters

```dart
@RouteAnnotation(path: '/details/:id', name: 'details')
class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = GoRouterState.of(context);
    final id = state.pathParameters['id'];
    
    return Scaffold(
      appBar: AppBar(title: Text('Details: $id')),
      body: Center(child: Text('Item ID: $id')),
    );
  }
}

// Navigate with parameters
NavigationService.navigateTo(
  DetailsRoute(),
  params: {'id': '123'},
);
```

### 4. Sub-routes

```dart
// Parent route
@RouteAnnotation(path: '/profile', name: 'profile')
class ProfilePage extends StatelessWidget {
  // ...
}

// Sub-route (won't be added to main routes list)
@RouteAnnotation(path: 'settings', name: 'settings', subRoute: true)
class ProfileSettingsPage extends StatelessWidget {
  // ...
}

// Then manually add sub-route in the generated parent route class
class ProfilePageRoute implements AppRoute {
  @override
  List<RouteBase> get routes => [
    ProfileSettingsPageSubRoute().toGoRoute(), // Add sub-route here
  ];
}
```

### 5. Access Control

```dart
// In your generated route class, override audience
class AdminPageRoute implements AppRoute {
  @override
  RouteAudience get audience => RouteAudience.vendorOnly;
  
  // ... other overrides
}

// Then check in redirect logic (see Step 1)
```

### 6. Custom Error Screens

```dart
// Override the error builder in your app
@Riverpod(keepAlive: true)
RouterErrorBuilder errorBuilder(Ref ref) {
  return CustomRouterErrorBuilder(); // Your custom implementation
}

class CustomRouterErrorBuilder extends RouterErrorBuilder {
  @override
  Widget buildErrorScreen(
    BuildContext context,
    GoRouterState state,
    NavExceptionHandler errorHandler,
  ) {
    // Your custom error screen
    return CustomErrorPage(error: state.error);
  }
}
```

## Project Structure

```
your_app/
├── lib/
│   ├── core/
│   │   └── router/
│   │       ├── app_router.dart          # ← Create this (providers)
│   │       ├── app_router.g.dart        # ← Generated
│   │       └── routes/
│   │           ├── app_routes.g.dart    # ← Generated by route_generator
│   │           ├── home_page.route.dart # ← Generated
│   │           └── details_page.route.dart
│   ├── features/
│   │   ├── home/
│   │   │   └── presentation/
│   │   │       └── pages/
│   │   │           └── home_page.dart   # ← Add @RouteAnnotation here
│   │   └── details/
│   │       └── presentation/
│   │           └── pages/
│   │               └── details_page.dart
│   └── main.dart
└── pubspec.yaml
```

## Required Dependencies

Add to your app's `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  go_router: ^14.6.2
  flutter_riverpod: ^2.6.1
  riverpod_annotation: ^2.6.1
  core:
    path: ../packages/core

dev_dependencies:
  build_runner: ^2.4.14
  riverpod_generator: ^2.6.4
```

## Troubleshooting

### Routes not generating?
```bash
dart run build_runner clean
dart run build_runner build --delete-conflicting-outputs
```

### NavigationService not working?
Ensure you initialized the navigator key:
```dart
NavigationService.navigatorKey = navigatorKey;
```