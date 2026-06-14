import 'package:flutter_test/flutter_test.dart';

import 'package:network/network.dart';

void main() {
  test('network package exports should be available', () {
    // Test that main exports are accessible
    expect(NetworkClient, isA<Type>());
    expect(BaseRepository, isA<Type>());
    expect(BaseDataSource, isA<Type>());
    expect(NetworkException, isA<Type>());
    expect(ApiResult, isA<Type>());
    expect(PageState, isA<Type>());
  });
}
