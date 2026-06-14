import 'package:flutter_test/flutter_test.dart';

import 'package:ui/ui.dart';

void main() {
  test('skeleton package exports correctly', () {
    // Verify that skeleton widgets are exported
    expect(AutoSkeletonLoader, isNotNull);
    expect(SkeletonShimmer, isNotNull);
    expect(SkeletonException, isNotNull);
  });
}
