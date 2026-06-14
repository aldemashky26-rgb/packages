# Flutter Route Generator

A custom build generator that automatically creates route files for Flutter applications using Go Router, based on annotations in your screen classes.

## Overview

This package provides a code generator that scans your Flutter project for classes annotated with `RouteAnnotation` and automatically generates:

1. Individual route class files for each annotated screen
2. A centralized `app_routes.g.dart` file containing a list of all routes

## Features

- **Annotation-based routing**: Simply annotate your screen classes to generate routes
- **Centralized route files**: All routes are generated in a single directory
- **Automatic route registration**: Routes are automatically added to the `appRoutes` list
- **Go Router integration**: Seamless integration with the go_router package

## Installation

1. Add the following dependencies to your `pubspec.yaml`:

```yaml
dependencies:
  go_router: ^x.x.x # Use the latest version

dev_dependencies:
  build_runner: ^x.x.x # Use the latest version
  source_gen: ^x.x.x # Use the latest version
```

2. Create a `build.yaml` file in your project root:

```yaml
targets:
  $default:
    builders:
      your_package_name:route_generator:
        enabled: true
        generate_for:
          - lib/features/**.dart

builders:
  route_generator:
    import: "route_generator_path"
    builder_factories: ["routeGenerator"]
    build_extensions: { ".dart": [".route.dart"] }
    auto_apply: dependents
    build_to: source
```

## Usage

### 1. Annotate your screen classes

```dart

@RouteAnnotation(
  path: '/profile',
  name: 'Profile',
)
class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Your screen implementation
  }
}

///Creating a subroute file
@RouteAnnotation(
  path: '/profile',
  name: 'Profile',
  subRoute: true
)
class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Your screen implementation
  }
}

```

You can add this snippet for easier implementation

```
{
  "Route": {
    "prefix": "route",
    "body": ["@RouteAnnotation(path: '/${1:}', name: '${1:}',subRoute: false)"],
    "description": "Creates a Route annotation."
  }
}
```

### 2. Run the build_runner

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 3. Use the generated appRoutes list

```dart
import 'package:go_router/go_router.dart';
import 'package:blackout-1/app/router/routes/app_routes.g.dart';   

final GoRouter router = GoRouter(
  routes: appRoutes.map((route) => route.toGoRoute()).toList(),
);
```

## How It Works

The generator consists of three main components:

1. **RouteGenerator**: Creates route class content based on annotations
2. **RouteOutputGenerator**: Handles file output and tracks all generated routes
3. **\_generateAppRoutesFile()**: Creates the centralized `app_routes.g.dart` file

### Generated Files

For each annotated class, the generator creates:

1. **Individual route file**: `your_screen_name.route.dart`
2. **Centralized route registry**: `app_routes.g.dart` containing all routes

## Implementation Details

The generator:

1. Scans for classes with the `RouteAnnotation`
2. Extracts route information (path, name, subRoute)
3. Generates individual route classes implementing `AppRoute`
4. Tracks all generated routes during the build process
5. Creates/updates the central `app_routes.g.dart` file

## Customization

You can modify the output directory by changing the path in the `routeGenerator` function:

```dart

const String outputPath = 'lib/app/router/routes'; //Change this

Builder routeGenerator(BuilderOptions options) {
  return LibraryBuilder(
    RouteOutputGenerator(
      RouteGenerator(),
      outputPath,
    ),
    generatedExtension: '.route.dart',
    header: '// GENERATED CODE - DO NOT MODIFY BY HAND',
  );
}

```

## ParameterizedRoutes

when the route required parameters you can manually change your generate app route to a ParameterizedRoute
Example:

```dart
class DetailsRoute implements ParameterizedRoute {

/*
Same AppRoute declarations
{ @overrides
   path, name, builder, routes, toGoRoute
}
*/

@override
Widget Function(BuildContext, GoRouterState) get builder => (context, state) {
// Calling the extractParameters method
final params = extractParameters(state);
return DetailsScreen(id: params['id'] ?? '');
};



@override
Map<String, String> extractParameters(GoRouterState state) {
// Create your own Strings map of parameters
return {'id': state.pathParameters['id'] ?? ''};
}
}
```

```
📦router
 ┣ 📂observers
 ┃ ┗ 📜navigator_observer.dart
 ┣ 📂routes
 ┃ ┣ 📜app_routes.g.dart
 ┃ ┗ 📜home_page.route.dart
 ┣ 📂service
 ┃ ┗ 📜navigation_service.dart
 ┣ 📜annotation.dart
 ┣ 📜app_router.dart
 ┣ 📜error_handler.dart
 ┗ 📜router_configs.dart
```
