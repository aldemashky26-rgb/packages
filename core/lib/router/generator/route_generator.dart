import 'dart:async';
import 'dart:io';

import 'package:analyzer/dart/element/element.dart';
import 'package:build/build.dart';
import 'package:path/path.dart' as pth;
import 'package:source_gen/source_gen.dart';

import '../annotation.dart';

const String outputPath = 'lib/core/router/routes';

Builder routeGenerator(BuilderOptions options) {
  // The second argument is the output path where we want the files to be written.
  return LibraryBuilder(
    RouteOutputGenerator(
      RouteGenerator(),
      outputPath,
    ), // Wrap RouteGenerator inside RouteOutputGenerator
    generatedExtension: '.route.dart',
    header: '// GENERATED CODE',
  );
}

/// The annotation generator that creates route class content
class RouteGenerator extends GeneratorForAnnotation<RouteAnnotation> {
  @override
  dynamic generateForAnnotatedElement(
    /// The Dart code element (class, function, etc.) with the annotation
    Element element,
    /// The annotation value
    ConstantReader annotation,
    /// Build system context (includes package name, input file path, etc.)
    BuildStep buildStep,
  ) {
    final path = annotation.read('path').stringValue;
    final name = annotation.read('name').stringValue;
    final subRoute = annotation.read('subRoute').boolValue;
    if (element is! ClassElement) {
      throw InvalidGenerationSourceError(
        'RouteAnnotation can only be applied to classes.',
        element: element,
      );
    }

    final screenClassName = element.displayName;

    // Get the package name dynamically from the build step
    final packageName = buildStep.inputId.package;
    // Get the relative path of the file being processed
    final relativePath = buildStep.inputId.path;
    // Remove 'lib/' prefix if present
    final importPath = relativePath.startsWith('lib/')
        ? relativePath.substring(4)
        : relativePath;

    return '''
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:core/core.dart'; // Import router_configs from core package
import 'package:$packageName/$importPath';     

class ${subRoute ? '${screenClassName}Sub' : screenClassName}Route implements AppRoute {
  @override
  String get path => '$path';

  @override
  String get name => '$name';

  @override
  Widget Function(BuildContext, GoRouterState) get builder => 
    (context, state) => const $screenClassName();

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
''';
  }
}

class RouteOutputGenerator extends Generator {
  final Generator _delegate;
  final String _outputPath;
  
  // List to keep track of all routes found during generation
  final List<String> _routeClasses = [];
  final List<String> _routeImports = [];

  RouteOutputGenerator(this._delegate, this._outputPath);

  @override
  Future<String?> generate(LibraryReader library, BuildStep buildStep) async {
    // Delegate the generation process to RouteGenerator
    final generated = await _delegate.generate(library, buildStep);

    if (generated != null && generated.isNotEmpty) {
      // Ensure the output directory exists
      final outputDir = Directory(_outputPath);
      if (!outputDir.existsSync()) {
        outputDir.createSync(recursive: true);
      }

      // Get the input file name and construct the output file name
      final inputFile = buildStep.inputId;
      final outputFileName = pth
          .basename(inputFile.path)
          .replaceFirst('.dart', '.route.dart');

      final outputFile = File(pth.join(_outputPath, outputFileName));

      if (outputFile.existsSync()) {
        return null;
      }

      // Write the generated content to the file system
      outputFile.writeAsStringSync(generated);

      // Extract the class name from the generated content to add to appRoutes
      final RegExp classRegExp = RegExp(
        r'class (\w+Route) implements AppRoute',
      );
      final match = classRegExp.firstMatch(generated);

      if (match != null) {
        final routeClassName = match.group(1)!;

        // Add the route class to our list
        _routeClasses.add(routeClassName);

        // Add the import statement (using relative path for flexibility)
        final importPath = 'package:core/core/router/routes/$outputFileName';
        _routeImports.add(importPath);

        // After processing the current file, regenerate app_routes.g.dart
        // by scanning ALL existing generated route files
        _generateAppRoutesFile();
      }
    }

    return null; // Return null as we don't need to return anything from this wrapper
  }

  void _generateAppRoutesFile() {
    final appRoutesFile = File(pth.join(_outputPath, 'app_routes.g.dart'));
    final outputDir = Directory(_outputPath);

    // 1. Collect all existing .route.g.dart files
    final routeFiles = outputDir
        .listSync()
        .whereType<File>()
        .where((file) => file.path.endsWith('.route.dart'))
        .toList();

    // 2. Extract route classes and imports from each file
    final imports = <String>{
      'import \'package:core/core.dart\';', // Import from core package
    };
    final routeClasses = <String>[];

    for (final file in routeFiles) {
      final content = file.readAsStringSync();

      // Extract the route class name (e.g., "HomePageRoute")
      final classMatch = RegExp(
        r'class (\w+Route) implements AppRoute',
      ).firstMatch(content);

      if (classMatch != null) {
        final className = classMatch.group(1)!;
        if (className.contains('Sub')) continue;
        routeClasses.add(className);

        // Extract the relative import path for this route file
        final importPath = pth.relative(file.path, from: _outputPath);
        imports.add('import \'$importPath\';');
      }
    }
    // Generate the list entries with "ClassName()"
    final routeInstances = routeClasses
        .map((className) => '$className()')
        .join(',\n  ');

    // 3. Generate the app_routes.g.dart content
    final content =
        '''
// GENERATED CODE - DO NOT MODIFY BY HAND

${imports.join('\n')}

final List<AppRoute> appRoutes = [
  $routeInstances,
];
''';

    // 4. Write the file
    appRoutesFile.writeAsStringSync(content);
  }
}
