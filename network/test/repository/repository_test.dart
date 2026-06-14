import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';

void main() {
  group('BaseRepository', () {
    late BaseRepository repository;

    setUp(() {
      repository = BaseRepository();
    });

    group('repository', () {
      test('should return raw JSON when no parser provided', () async {
        final data = {'key': 'value'};
        final result = await repository.repository<Map<String, dynamic>>(
          () async => data,
        );

        expect(result, data);
      });

      test('should parse JSON with modelParser', () async {
        final data = {'id': 1, 'name': 'Test'};
        final result = await repository.repository<TestModel>(
          () async => data,
          modelParser: (json) => TestModel.fromJson(json),
        );

        expect(result.id, 1);
        expect(result.name, 'Test');
      });

      test('should extract data using dataKey', () async {
        final data = {
          'status': 'success',
          'data': {'id': 1, 'name': 'Test'},
        };

        final result = await repository.repository<TestModel>(
          () async => data,
          modelParser: (json) => TestModel.fromJson(json),
          dataKey: 'data',
        );

        expect(result.id, 1);
        expect(result.name, 'Test');
      });

      test('should handle pagination', () async {
        final data = {
          'pagination': {
            'current_page': 1,
            'per_page': 20,
            'total': 100,
          },
          'data': [
            {'id': 1, 'name': 'Item 1'},
            {'id': 2, 'name': 'Item 2'},
          ],
        };

        final result = await repository.repository<PageResponse<TestModel>>(
          () async => data,
          modelParser: (json) => TestModel.fromJson(json),
          paginate: true,
        );

        expect(result.pagination.currentPage, 1);
        expect(result.pagination.total, 100);
        expect(result.data.length, 2);
        expect(result.data[0].id, 1);
        expect(result.data[1].id, 2);
      });

      test('should rethrow NetworkException', () async {
        final exception = NetworkException(message: 'Network error');

        expect(
          () => repository.repository(
            () async => throw exception,
          ),
          throwsA(isA<NetworkException>()),
        );
      });

      test('should throw ParsingException on parsing error', () async {
        expect(
          () => repository.repository<TestModel>(
            () async => {'invalid': 'data'},
            modelParser: (json) => TestModel.fromJson(json),
          ),
          throwsA(isA<ParsingException>()),
        );
      });
    });

    group('repositoryList', () {
      test('should parse list of items', () async {
        final data = [
          {'id': 1, 'name': 'Item 1'},
          {'id': 2, 'name': 'Item 2'},
        ];

        final result = await repository.repositoryList<TestModel>(
          () async => data,
          (json) => TestModel.fromJson(json),
        );

        expect(result.length, 2);
        expect(result[0].id, 1);
        expect(result[1].id, 2);
      });

      test('should extract list using dataKey', () async {
        final data = {
          'status': 'success',
          'items': [
            {'id': 1, 'name': 'Item 1'},
          ],
        };

        final result = await repository.repositoryList<TestModel>(
          () async => data,
          (json) => TestModel.fromJson(json),
          dataKey: 'items',
        );

        expect(result.length, 1);
        expect(result[0].id, 1);
      });

      test('should rethrow NetworkException', () async {
        final exception = NetworkException(message: 'Network error');

        expect(
          () => repository.repositoryList<TestModel>(
            () async => throw exception,
            (json) => TestModel.fromJson(json),
          ),
          throwsA(isA<NetworkException>()),
        );
      });

      test('should throw ParsingException on parsing error', () async {
        expect(
          () => repository.repositoryList<TestModel>(
            () async => ['invalid'],
            (json) => TestModel.fromJson(json),
          ),
          throwsA(isA<ParsingException>()),
        );
      });
    });
  });
}

// Helper class for testing
class TestModel {
  final int id;
  final String name;

  TestModel({required this.id, required this.name});

  factory TestModel.fromJson(Map<String, dynamic> json) {
    return TestModel(
      id: json['id'] as int,
      name: json['name'] as String,
    );
  }
}
