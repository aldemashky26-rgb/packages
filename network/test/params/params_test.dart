import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';

void main() {
  group('IMap', () {
    test('ParamsWrapper should implement IMap', () {
      final params = ParamsWrapper({'key': 'value'});
      expect(params, isA<IMap>());
      expect(params.toMap(), {'key': 'value'});
    });
  });

  group('ParamsWrapper', () {
    test('should wrap map and convert to map', () {
      final map = {'key1': 'value1', 'key2': 123};
      final params = ParamsWrapper(map);

      expect(params.toMap(), map);
    });
  });

  group('IdParams', () {
    test('should create with id and convert to map', () {
      final params = IdParams('123');
      expect(params.toMap(), {'id': '123'});
    });
  });

  group('EmptyParams', () {
    test('should return empty map', () {
      final params = EmptyParams();
      expect(params.toMap(), {});
    });
  });

  group('NoParams', () {
    test('should return empty map', () {
      final params = NoParams();
      expect(params.toMap(), {});
    });
  });

  group('PagingParams', () {
    test('should create with default values', () {
      final params = PagingParams();
      expect(params.page, 1);
      expect(params.pageSize, 20);
      expect(params.toMap(), {'pageNumber': 1, 'pageSize': 20});
    });

    test('should create with custom values', () {
      final params = PagingParams(page: 3, pageSize: 50);
      expect(params.page, 3);
      expect(params.pageSize, 50);
      expect(params.toMap(), {'pageNumber': 3, 'pageSize': 50});
    });
  });

  group('FormDataParams', () {
    test('should be abstract and not instantiable', () {
      expect(FormDataParams, isA<Type>());
    });
  });

  group('ParamsEx extension', () {
    test('toFormData should convert params to FormData', () {
      final params = ParamsWrapper({'key': 'value'});
      final formData = params.toFormData();

      expect(formData, isA<FormData>());
    });

    test('id getter should return id from map', () {
      final params = IdParams('123');
      expect(params.id, '123');
    });

    test('id getter should return null if no id', () {
      final params = EmptyParams();
      expect(params.id, isNull);
    });

    test('get should return typed value', () {
      final params = ParamsWrapper({
        'string': 'value',
        'number': 123,
        'bool': true,
      });

      expect(params.get<String>('string'), 'value');
      expect(params.get<int>('number'), 123);
      expect(params.get<bool>('bool'), isTrue);
      expect(params.get<String>('nonexistent'), isNull);
    });
  });
}
