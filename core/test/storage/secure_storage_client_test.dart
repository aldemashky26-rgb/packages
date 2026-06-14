import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mocktail/mocktail.dart';
import '../../lib/storage/storage_client.dart';
import '../../lib/storage/secure_storage_client.dart';
import '../../lib/storage/storage_exception.dart';

void main() {
  group('SecureStorageClient', () {
    late MockFlutterSecureStorage mockSecureStorage;
    late SecureStorageClient client;

    setUp(() {
      mockSecureStorage = MockFlutterSecureStorage();
      client = SecureStorageClient(mockSecureStorage);
    });

    group('write', () {
      test('should write String value', () async {
        when(() => mockSecureStorage.write(key: 'key', value: 'value'))
            .thenAnswer((_) async => {});

        await client.write<String>(key: 'key', value: 'value');

        verify(() => mockSecureStorage.write(key: 'key', value: 'value'))
            .called(1);
      });

      test('should write int value as string', () async {
        when(() => mockSecureStorage.write(key: 'key', value: '42'))
            .thenAnswer((_) async => {});

        await client.write<int>(key: 'key', value: 42);

        verify(() => mockSecureStorage.write(key: 'key', value: '42'))
            .called(1);
      });

      test('should write double value as string', () async {
        when(() => mockSecureStorage.write(key: 'key', value: '3.14'))
            .thenAnswer((_) async => {});

        await client.write<double>(key: 'key', value: 3.14);

        verify(() => mockSecureStorage.write(key: 'key', value: '3.14'))
            .called(1);
      });

      test('should write bool value as string', () async {
        when(() => mockSecureStorage.write(key: 'key', value: 'true'))
            .thenAnswer((_) async => {});

        await client.write<bool>(key: 'key', value: true);

        verify(() => mockSecureStorage.write(key: 'key', value: 'true'))
            .called(1);
      });

      test('should write Map as JSON string', () async {
        final map = {'key1': 'value1', 'key2': 42};
        final jsonString = jsonEncode(map);
        when(() => mockSecureStorage.write(key: 'key', value: jsonString))
            .thenAnswer((_) async => {});

        await client.write<Map<String, dynamic>>(key: 'key', value: map);

        verify(() => mockSecureStorage.write(key: 'key', value: jsonString))
            .called(1);
      });

      test('should write List as JSON string', () async {
        final list = [1, 2, 3];
        final jsonString = jsonEncode(list);
        when(() => mockSecureStorage.write(key: 'key', value: jsonString))
            .thenAnswer((_) async => {});

        await client.write<List<int>>(key: 'key', value: list);

        verify(() => mockSecureStorage.write(key: 'key', value: jsonString))
            .called(1);
      });

      test('should throw StorageException for unsupported type', () async {
        expect(
          () => client.write<Object>(key: 'key', value: Object()),
          throwsA(isA<StorageException>()),
        );
      });

      test('should throw StorageException on write failure', () async {
        when(() => mockSecureStorage.write(key: 'key', value: 'value'))
            .thenThrow(Exception('Write failed'));

        expect(
          () => client.write<String>(key: 'key', value: 'value'),
          throwsA(isA<StorageException>()),
        );
      });
    });

    group('read', () {
      test('should read String value', () async {
        when(() => mockSecureStorage.read(key: 'key'))
            .thenAnswer((_) async => 'value');

        final result = await client.read<String>(key: 'key');

        expect(result, 'value');
        verify(() => mockSecureStorage.read(key: 'key')).called(1);
      });

      test('should read int value from string', () async {
        when(() => mockSecureStorage.read(key: 'key'))
            .thenAnswer((_) async => '42');

        final result = await client.read<int>(key: 'key');

        expect(result, 42);
      });

      test('should return null for invalid int string', () async {
        when(() => mockSecureStorage.read(key: 'key'))
            .thenAnswer((_) async => 'invalid');

        final result = await client.read<int>(key: 'key');

        expect(result, isNull);
      });

      test('should read double value from string', () async {
        when(() => mockSecureStorage.read(key: 'key'))
            .thenAnswer((_) async => '3.14');

        final result = await client.read<double>(key: 'key');

        expect(result, 3.14);
      });

      test('should return null for invalid double string', () async {
        when(() => mockSecureStorage.read(key: 'key'))
            .thenAnswer((_) async => 'invalid');

        final result = await client.read<double>(key: 'key');

        expect(result, isNull);
      });

      test('should read bool value from string', () async {
        when(() => mockSecureStorage.read(key: 'key'))
            .thenAnswer((_) async => 'true');

        final result = await client.read<bool>(key: 'key');

        expect(result, isTrue);
      });

      test('should read false bool value from string', () async {
        when(() => mockSecureStorage.read(key: 'key'))
            .thenAnswer((_) async => 'false');

        final result = await client.read<bool>(key: 'key');

        expect(result, isFalse);
      });

      test('should return null when key does not exist', () async {
        when(() => mockSecureStorage.read(key: 'key'))
            .thenAnswer((_) async => null);

        final result = await client.read<String>(key: 'key');

        expect(result, isNull);
      });

      test('should decode JSON Map from string', () async {
        final map = {'key1': 'value1', 'key2': 42};
        when(() => mockSecureStorage.read(key: 'key'))
            .thenAnswer((_) async => jsonEncode(map));

        final result = await client.read<Map<String, dynamic>>(key: 'key');

        expect(result, map);
      });

      test('should decode JSON List from string', () async {
        final list = [1, 2, 3];
        when(() => mockSecureStorage.read(key: 'key'))
            .thenAnswer((_) async => jsonEncode(list));

        final result = await client.read<List<int>>(key: 'key');

        expect(result, list);
      });

      test('should throw StorageException on read failure', () async {
        when(() => mockSecureStorage.read(key: 'key'))
            .thenThrow(Exception('Read failed'));

        expect(
          () => client.read<String>(key: 'key'),
          throwsA(isA<StorageException>()),
        );
      });
    });

    group('delete', () {
      test('should delete key', () async {
        when(() => mockSecureStorage.delete(key: 'key'))
            .thenAnswer((_) async => {});

        await client.delete(key: 'key');

        verify(() => mockSecureStorage.delete(key: 'key')).called(1);
      });
    });

    group('clear', () {
      test('should clear all secure storage', () async {
        when(() => mockSecureStorage.deleteAll()).thenAnswer((_) async => {});

        await client.clear();

        verify(() => mockSecureStorage.deleteAll()).called(1);
      });
    });

    group('contains', () {
      test('should return true when key exists', () async {
        when(() => mockSecureStorage.read(key: 'key'))
            .thenAnswer((_) async => 'value');

        final result = await client.contains(key: 'key');

        expect(result, isTrue);
        verify(() => mockSecureStorage.read(key: 'key')).called(1);
      });

      test('should return false when key does not exist', () async {
        when(() => mockSecureStorage.read(key: 'key'))
            .thenAnswer((_) async => null);

        final result = await client.contains(key: 'key');

        expect(result, isFalse);
      });
    });

    group('StorageClient interface', () {
      test('should implement StorageClient', () {
        expect(client, isA<StorageClient>());
      });
    });
  });
}

class MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {}
