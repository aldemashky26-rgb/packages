import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../lib/storage/storage_client.dart';
import '../../lib/storage/shared_preferences_storage_client.dart';
import '../../lib/storage/storage_exception.dart';

void main() {
  group('SharedPreferencesStorageClient', () {
    late MockSharedPreferences mockPrefs;
    late SharedPreferencesStorageClient client;

    setUp(() {
      mockPrefs = MockSharedPreferences();
      client = SharedPreferencesStorageClient(mockPrefs);
    });

    group('write', () {
      test('should write String value', () async {
        when(() => mockPrefs.setString('key', 'value'))
            .thenAnswer((_) async => true);

        await client.write<String>(key: 'key', value: 'value');

        verify(() => mockPrefs.setString('key', 'value')).called(1);
      });

      test('should write int value', () async {
        when(() => mockPrefs.setInt('key', 42))
            .thenAnswer((_) async => true);

        await client.write<int>(key: 'key', value: 42);

        verify(() => mockPrefs.setInt('key', 42)).called(1);
      });

      test('should write bool value', () async {
        when(() => mockPrefs.setBool('key', true))
            .thenAnswer((_) async => true);

        await client.write<bool>(key: 'key', value: true);

        verify(() => mockPrefs.setBool('key', true)).called(1);
      });

      test('should write double value', () async {
        when(() => mockPrefs.setDouble('key', 3.14))
            .thenAnswer((_) async => true);

        await client.write<double>(key: 'key', value: 3.14);

        verify(() => mockPrefs.setDouble('key', 3.14)).called(1);
      });

      test('should write List<String> value', () async {
        final list = ['item1', 'item2'];
        when(() => mockPrefs.setStringList('key', list))
            .thenAnswer((_) async => true);

        await client.write<List<String>>(key: 'key', value: list);

        verify(() => mockPrefs.setStringList('key', list)).called(1);
      });

      test('should write Map as JSON string', () async {
        final map = {'key1': 'value1', 'key2': 42};
        when(() => mockPrefs.setString('key', jsonEncode(map)))
            .thenAnswer((_) async => true);

        await client.write<Map<String, dynamic>>(key: 'key', value: map);

        verify(() => mockPrefs.setString('key', jsonEncode(map))).called(1);
      });

      test('should write List as JSON string', () async {
        final list = [1, 2, 3];
        when(() => mockPrefs.setString('key', jsonEncode(list)))
            .thenAnswer((_) async => true);

        await client.write<List<int>>(key: 'key', value: list);

        verify(() => mockPrefs.setString('key', jsonEncode(list))).called(1);
      });

      test('should throw StorageException for unsupported type', () async {
        expect(
          () => client.write<Object>(key: 'key', value: Object()),
          throwsA(isA<StorageException>()),
        );
      });

      test('should throw StorageException on write failure', () async {
        when(() => mockPrefs.setString('key', 'value'))
            .thenThrow(Exception('Write failed'));

        expect(
          () => client.write<String>(key: 'key', value: 'value'),
          throwsA(isA<StorageException>()),
        );
      });
    });

    group('read', () {
      test('should read String value', () {
        when(() => mockPrefs.containsKey('key')).thenReturn(true);
        when(() => mockPrefs.get('key')).thenReturn('value');

        final result = client.read<String>(key: 'key');

        expect(result, 'value');
        verify(() => mockPrefs.containsKey('key')).called(1);
        verify(() => mockPrefs.get('key')).called(1);
      });

      test('should read int value', () {
        when(() => mockPrefs.containsKey('key')).thenReturn(true);
        when(() => mockPrefs.get('key')).thenReturn(42);

        final result = client.read<int>(key: 'key');

        expect(result, 42);
      });

      test('should read bool value', () {
        when(() => mockPrefs.containsKey('key')).thenReturn(true);
        when(() => mockPrefs.get('key')).thenReturn(true);

        final result = client.read<bool>(key: 'key');

        expect(result, isTrue);
      });

      test('should read double value', () {
        when(() => mockPrefs.containsKey('key')).thenReturn(true);
        when(() => mockPrefs.get('key')).thenReturn(3.14);

        final result = client.read<double>(key: 'key');

        expect(result, 3.14);
      });

      test('should return null when key does not exist', () {
        when(() => mockPrefs.containsKey('key')).thenReturn(false);

        final result = client.read<String>(key: 'key');

        expect(result, isNull);
        verifyNever(() => mockPrefs.get('key'));
      });

      test('should decode JSON Map from string', () {
        final map = {'key1': 'value1', 'key2': 42};
        when(() => mockPrefs.containsKey('key')).thenReturn(true);
        when(() => mockPrefs.get('key')).thenReturn(jsonEncode(map));

        final result = client.read<Map<String, dynamic>>(key: 'key');

        expect(result, map);
      });

      test('should decode JSON List from string', () {
        final list = [1, 2, 3];
        when(() => mockPrefs.containsKey('key')).thenReturn(true);
        when(() => mockPrefs.get('key')).thenReturn(jsonEncode(list));

        final result = client.read<List<dynamic>>(key: 'key');

        expect(result, list);
      });

      test('should return null for invalid JSON', () {
        when(() => mockPrefs.containsKey('key')).thenReturn(true);
        when(() => mockPrefs.get('key')).thenReturn('invalid json');

        final result = client.read<Map<String, dynamic>>(key: 'key');

        expect(result, isNull);
      });

      test('should throw StorageException on read failure', () {
        when(() => mockPrefs.containsKey('key')).thenReturn(true);
        when(() => mockPrefs.get('key')).thenThrow(Exception('Read failed'));

        expect(
          () => client.read<String>(key: 'key'),
          throwsA(isA<StorageException>()),
        );
      });
    });

    group('delete', () {
      test('should delete key', () async {
        when(() => mockPrefs.remove('key')).thenAnswer((_) async => true);

        await client.delete(key: 'key');

        verify(() => mockPrefs.remove('key')).called(1);
      });
    });

    group('clear', () {
      test('should clear all preferences', () async {
        when(() => mockPrefs.clear()).thenAnswer((_) async => true);

        await client.clear();

        verify(() => mockPrefs.clear()).called(1);
      });
    });

    group('contains', () {
      test('should return true when key exists', () async {
        when(() => mockPrefs.containsKey('key')).thenReturn(true);

        final result = await client.contains(key: 'key');

        expect(result, isTrue);
        verify(() => mockPrefs.containsKey('key')).called(1);
      });

      test('should return false when key does not exist', () async {
        when(() => mockPrefs.containsKey('key')).thenReturn(false);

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

class MockSharedPreferences extends Mock implements SharedPreferences {}
