import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/skeleton/auto_skeleton_loader.dart';
import 'package:ui/skeleton/skeleton_exception.dart';
import 'package:ui/skeleton/skeleton_shimmer.dart';

void main() {
  group('AutoSkeletonLoader', () {
    testWidgets('should show child when isLoading is false', (tester) async {
      const child = Text('Hello World');

      await tester.pumpWidget(
        const MaterialApp(
          home: AutoSkeletonLoader(isLoading: false, child: child),
        ),
      );

      expect(find.text('Hello World'), findsOneWidget);
      expect(find.byType(SkeletonShimmer), findsNothing);
    });

    testWidgets('should show skeleton when isLoading is true', (tester) async {
      const child = Text('Hello World');

      await tester.pumpWidget(
        const MaterialApp(
          home: AutoSkeletonLoader(isLoading: true, child: child),
        ),
      );

      expect(find.byType(SkeletonShimmer), findsOneWidget);
      expect(find.byType(IgnorePointer), findsOneWidget);
      expect(find.byType(ColorFiltered), findsOneWidget);
      expect(find.byType(Opacity), findsOneWidget);
    });

    testWidgets('should disable interaction when ignorePointer is true', (
      tester,
    ) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: AutoSkeletonLoader(
            isLoading: true,
            ignorePointer: true,
            child: GestureDetector(
              onTap: () => tapped = true,
              child: const Text('Tap me'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Tap me'));
      await tester.pump();

      expect(tapped, isFalse);
    });

    testWidgets('should allow interaction when ignorePointer is false', (
      tester,
    ) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: AutoSkeletonLoader(
            isLoading: true,
            ignorePointer: false,
            child: GestureDetector(
              onTap: () => tapped = true,
              child: const Text('Tap me'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Tap me'));
      await tester.pump();

      expect(tapped, isTrue);
    });

    testWidgets('should use custom colors', (tester) async {
      const customBaseColor = Color(0xFFCCCCCC);
      const customHighlightColor = Color(0xFFFFFFFF);

      await tester.pumpWidget(
        const MaterialApp(
          home: AutoSkeletonLoader(
            isLoading: true,
            baseColor: customBaseColor,
            highlightColor: customHighlightColor,
            child: Text('Test'),
          ),
        ),
      );

      expect(find.byType(SkeletonShimmer), findsOneWidget);
      final shimmer = tester.widget<SkeletonShimmer>(
        find.byType(SkeletonShimmer),
      );
      expect(shimmer.baseColor, customBaseColor);
      expect(shimmer.highlightColor, customHighlightColor);
    });

    testWidgets('should use custom shimmer duration', (tester) async {
      const customDuration = Duration(milliseconds: 2000);

      await tester.pumpWidget(
        const MaterialApp(
          home: AutoSkeletonLoader(
            isLoading: true,
            shimmerDuration: customDuration,
            child: Text('Test'),
          ),
        ),
      );

      expect(find.byType(SkeletonShimmer), findsOneWidget);
      final shimmer = tester.widget<SkeletonShimmer>(
        find.byType(SkeletonShimmer),
      );
      expect(shimmer.duration, customDuration);
    });

    testWidgets('should use custom shimmer direction', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: AutoSkeletonLoader(
            isLoading: true,
            shimmerDirection: ShimmerDirection.ttb,
            child: Text('Test'),
          ),
        ),
      );

      expect(find.byType(SkeletonShimmer), findsOneWidget);
      final shimmer = tester.widget<SkeletonShimmer>(
        find.byType(SkeletonShimmer),
      );
      expect(shimmer.direction, ShimmerDirection.ttb);
    });

    testWidgets('should use custom opacity', (tester) async {
      const customOpacity = 0.8;

      await tester.pumpWidget(
        const MaterialApp(
          home: AutoSkeletonLoader(
            isLoading: true,
            opacity: customOpacity,
            child: Text('Test'),
          ),
        ),
      );

      expect(find.byType(Opacity), findsOneWidget);
      final opacity = tester.widget<Opacity>(find.byType(Opacity));
      expect(opacity.opacity, customOpacity);
    });

    test('should throw assertion error for invalid opacity', () {
      expect(
        () => AutoSkeletonLoader(
          isLoading: true,
          opacity: 1.5, // Invalid: > 1.0
          child: const Text('Test'),
        ),
        throwsAssertionError,
      );

      expect(
        () => AutoSkeletonLoader(
          isLoading: true,
          opacity: -0.5, // Invalid: < 0.0
          child: const Text('Test'),
        ),
        throwsAssertionError,
      );
    });

    testWidgets('should toggle between skeleton and normal view', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: AutoSkeletonLoader(isLoading: false, child: Text('Hello')),
        ),
      );

      // Initially not loading
      expect(find.byType(SkeletonShimmer), findsNothing);
      expect(find.text('Hello'), findsOneWidget);

      // Set loading to true
      await tester.pumpWidget(
        const MaterialApp(
          home: AutoSkeletonLoader(isLoading: true, child: Text('Hello')),
        ),
      );
      await tester.pump();

      expect(find.byType(SkeletonShimmer), findsOneWidget);

      // Set loading to false
      await tester.pumpWidget(
        const MaterialApp(
          home: AutoSkeletonLoader(isLoading: false, child: Text('Hello')),
        ),
      );
      await tester.pump();

      expect(find.byType(SkeletonShimmer), findsNothing);
      expect(find.text('Hello'), findsOneWidget);
    });
  });

  group('SkeletonShimmer', () {
    testWidgets('should create shimmer effect', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: SkeletonShimmer(child: Text('Test'))),
      );

      expect(find.byType(ShaderMask), findsOneWidget);
      expect(find.byType(AnimatedBuilder), findsOneWidget);
    });

    testWidgets('should use custom colors', (tester) async {
      const customBaseColor = Color(0xFFAAAAAA);
      const customHighlightColor = Color(0xFFEEEEEE);

      await tester.pumpWidget(
        const MaterialApp(
          home: SkeletonShimmer(
            baseColor: customBaseColor,
            highlightColor: customHighlightColor,
            child: Text('Test'),
          ),
        ),
      );

      expect(find.byType(SkeletonShimmer), findsOneWidget);
    });

    testWidgets('should use custom duration', (tester) async {
      const customDuration = Duration(milliseconds: 3000);

      await tester.pumpWidget(
        const MaterialApp(
          home: SkeletonShimmer(duration: customDuration, child: Text('Test')),
        ),
      );

      expect(find.byType(SkeletonShimmer), findsOneWidget);
    });

    testWidgets('should use custom direction', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: SkeletonShimmer(
            direction: ShimmerDirection.rtl,
            child: Text('Test'),
          ),
        ),
      );

      expect(find.byType(SkeletonShimmer), findsOneWidget);
    });
  });

  group('ShimmerDirection', () {
    test('should have correct begin and end alignments', () {
      expect(ShimmerDirection.ltr.begin, Alignment.centerLeft);
      expect(ShimmerDirection.ltr.end, Alignment.centerRight);

      expect(ShimmerDirection.rtl.begin, Alignment.centerRight);
      expect(ShimmerDirection.rtl.end, Alignment.centerLeft);

      expect(ShimmerDirection.ttb.begin, Alignment.topCenter);
      expect(ShimmerDirection.ttb.end, Alignment.bottomCenter);

      expect(ShimmerDirection.btt.begin, Alignment.bottomCenter);
      expect(ShimmerDirection.btt.end, Alignment.topCenter);
    });
  });

  group('SkeletonException', () {
    test('should create exception with message', () {
      final exception = SkeletonException(message: 'Test error');
      expect(exception.message, 'Test error');
      expect(exception.originalError, isNull);
    });

    test('should create exception with message and original error', () {
      final originalError = Exception('Original');
      final exception = SkeletonException(
        message: 'Test error',
        originalError: originalError,
      );
      expect(exception.message, 'Test error');
      expect(exception.originalError, originalError);
    });

    test('should format toString correctly without original error', () {
      final exception = SkeletonException(message: 'Test error');
      expect(exception.toString(), 'SkeletonException: Test error');
    });

    test('should format toString correctly with original error', () {
      final originalError = Exception('Original');
      final exception = SkeletonException(
        message: 'Test error',
        originalError: originalError,
      );
      final toString = exception.toString();
      expect(toString, contains('SkeletonException: Test error'));
      expect(toString, contains('Original error:'));
    });
  });
}
