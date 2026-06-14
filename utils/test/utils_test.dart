import 'package:flutter_test/flutter_test.dart';

import 'package:utils/utils.dart';

void main() {
  group('Permissions', () {
    test('PermissionHandlerService should be instantiable', () {
      final service = PermissionHandlerService();
      expect(service, isNotNull);
      expect(service, isA<PermissionService>());
    });

    test('PermissionType enum should have all expected values', () {
      expect(PermissionType.values.length, 6);
      expect(PermissionType.values, contains(PermissionType.camera));
      expect(PermissionType.values, contains(PermissionType.location));
      expect(PermissionType.values, contains(PermissionType.storage));
      expect(PermissionType.values, contains(PermissionType.microphone));
      expect(PermissionType.values, contains(PermissionType.contacts));
      expect(PermissionType.values, contains(PermissionType.notifications));
    });

    test('PermissionStatus enum should have all expected values', () {
      expect(PermissionStatus.values.length, 6);
      expect(PermissionStatus.values, contains(PermissionStatus.granted));
      expect(PermissionStatus.values, contains(PermissionStatus.denied));
      expect(
        PermissionStatus.values,
        contains(PermissionStatus.permanentlyDenied),
      );
      expect(PermissionStatus.values, contains(PermissionStatus.restricted));
      expect(PermissionStatus.values, contains(PermissionStatus.limited));
      expect(PermissionStatus.values, contains(PermissionStatus.provisional));
    });
  });
}
