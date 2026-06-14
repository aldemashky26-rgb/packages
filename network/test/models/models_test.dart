import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';

void main() {
  group('NetworkMethod', () {
    test('should have all HTTP methods', () {
      expect(NetworkMethod.values.length, 5);
      expect(NetworkMethod.values, contains(NetworkMethod.get));
      expect(NetworkMethod.values, contains(NetworkMethod.post));
      expect(NetworkMethod.values, contains(NetworkMethod.put));
      expect(NetworkMethod.values, contains(NetworkMethod.patch));
      expect(NetworkMethod.values, contains(NetworkMethod.delete));
    });
  });

  group('NetworkFileInfo', () {
    test('should create with required fields', () {
      final file = File('test.txt');
      final fileInfo = NetworkFileInfo(
        fieldName: 'document',
        file: file,
      );

      expect(fileInfo.fieldName, 'document');
      expect(fileInfo.file, file);
      expect(fileInfo.fileName, isNull);
    });

    test('should create with optional fileName', () {
      final file = File('test.txt');
      final fileInfo = NetworkFileInfo(
        fieldName: 'document',
        file: file,
        fileName: 'custom_name.txt',
      );

      expect(fileInfo.fileName, 'custom_name.txt');
    });
  });

  group('NetworkRequest', () {
    test('should create basic request', () {
      final request = NetworkRequest(
        path: '/api/users',
        method: NetworkMethod.get,
      );

      expect(request.path, '/api/users');
      expect(request.method, NetworkMethod.get);
      expect(request.queryParams, isNull);
      expect(request.headers, isNull);
      expect(request.body, isNull);
      expect(request.files, isNull);
      expect(request.isMultipart, isFalse);
    });

    test('should create request with all parameters', () {
      final request = NetworkRequest(
        path: '/api/users',
        method: NetworkMethod.post,
        queryParams: {'page': 1},
        headers: {'Content-Type': 'application/json'},
        body: {'name': 'John'},
        extra: {'encrypt': true},
      );

      expect(request.path, '/api/users');
      expect(request.method, NetworkMethod.post);
      expect(request.queryParams, {'page': 1});
      expect(request.headers, {'Content-Type': 'application/json'});
      expect(request.body, {'name': 'John'});
      expect(request.extra, {'encrypt': true});
    });

    test('isMultipart should return true when files are provided', () {
      final file = File('test.txt');
      final request = NetworkRequest(
        path: '/api/upload',
        method: NetworkMethod.post,
        files: [
          NetworkFileInfo(fieldName: 'file', file: file),
        ],
      );

      expect(request.isMultipart, isTrue);
    });

    test('isMultipart should return false when no files', () {
      final request = NetworkRequest(
        path: '/api/users',
        method: NetworkMethod.get,
      );

      expect(request.isMultipart, isFalse);
    });
  });

  group('PaginationData', () {
    test('should create from JSON', () {
      final json = {
        'current_page': 1,
        'per_page': 20,
        'total': 100,
      };

      final pagination = PaginationData.fromJson(json);

      expect(pagination.currentPage, 1);
      expect(pagination.perPage, 20);
      expect(pagination.total, 100);
      expect(pagination.pageCount, 5); // ceil(100/20)
    });

    test('should calculate pageCount correctly', () {
      final json = {
        'current_page': 1,
        'per_page': 15,
        'total': 47,
      };

      final pagination = PaginationData.fromJson(json);
      expect(pagination.pageCount, 4); // ceil(47/15) = 4
    });

    test('should convert to JSON', () {
      final pagination = PaginationData(
        currentPage: 2,
        perPage: 20,
        total: 100,
        pageCount: 5,
      );

      final json = pagination.toJson();

      expect(json['current_page'], 2);
      expect(json['per_page'], 20);
      expect(json['total'], 100);
    });
  });

  group('PageResponse', () {
    test('should create with pagination and data', () {
      final pagination = PaginationData(
        currentPage: 1,
        perPage: 20,
        total: 100,
        pageCount: 5,
      );
      final data = ['item1', 'item2'];

      final pageResponse = PageResponse<String>(
        pagination: pagination,
        data: data,
      );

      expect(pageResponse.pagination, pagination);
      expect(pageResponse.data, data);
    });
  });

  group('BaseResponse', () {
    test('should create from JSON without parser', () {
      final json = {
        'success': true,
        'message': 'Success',
        'data': {'key': 'value'},
      };

      final response = BaseResponse.fromJson(json);

      expect(response.success, isTrue);
      expect(response.message, 'Success');
      expect(response.data, {'key': 'value'});
    });

    test('should create from JSON with parser', () {
      final json = {
        'success': true,
        'message': 'Success',
        'data': {'id': 1, 'name': 'Test'},
      };

      final response = BaseResponse<Map<String, dynamic>>.fromJson(
        json,
        (data) => data as Map<String, dynamic>,
      );

      expect(response.success, isTrue);
      expect(response.data, {'id': 1, 'name': 'Test'});
    });

    test('should handle missing success field', () {
      final json = {
        'message': 'Success',
        'data': {},
      };

      final response = BaseResponse.fromJson(json);
      expect(response.success, isFalse);
    });
  });
}
