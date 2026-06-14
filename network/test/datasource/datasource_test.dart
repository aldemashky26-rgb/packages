import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';

void main() {
  group('BaseDataSource', () {
    late MockNetworkClient mockNetworkClient;
    late BaseDataSource dataSource;

    setUp(() {
      mockNetworkClient = MockNetworkClient();
      dataSource = BaseDataSource(mockNetworkClient);
    });

    group('makeRequest', () {
      test('should make GET request successfully', () async {
        final response = {'id': 1, 'name': 'Test'};
        when(() => mockNetworkClient.request<Map<String, dynamic>>(
              request: any(named: 'request'),
            )).thenAnswer((_) async => response);

        final result = await dataSource.makeRequest(
          endpoint: '/api/users',
          method: NetworkMethod.get,
        );

        expect(result, response);
        verify(() => mockNetworkClient.request<Map<String, dynamic>>(
              request: any(
                named: 'request',
                that: predicate<NetworkRequest>(
                  (r) => r.path == '/api/users' && r.method == NetworkMethod.get,
                ),
              ),
            )).called(1);
      });

      test('should make POST request with body', () async {
        final requestBody = {'name': 'John'};
        final response = {'id': 1, 'name': 'John'};

        when(() => mockNetworkClient.request<Map<String, dynamic>>(
              request: any(named: 'request'),
            )).thenAnswer((_) async => response);

        final result = await dataSource.makeRequest(
          endpoint: '/api/users',
          method: NetworkMethod.post,
          data: requestBody,
        );

        expect(result, response);
        verify(() => mockNetworkClient.request<Map<String, dynamic>>(
              request: any(
                named: 'request',
                that: predicate<NetworkRequest>(
                  (r) => r.body == requestBody,
                ),
              ),
            )).called(1);
      });

      test('should include query parameters', () async {
        final queryParams = {'page': 1, 'limit': 10};
        final response = {'data': []};

        when(() => mockNetworkClient.request<Map<String, dynamic>>(
              request: any(named: 'request'),
            )).thenAnswer((_) async => response);

        await dataSource.makeRequest(
          endpoint: '/api/users',
          method: NetworkMethod.get,
          queryParams: queryParams,
        );

        verify(() => mockNetworkClient.request<Map<String, dynamic>>(
              request: any(
                named: 'request',
                that: predicate<NetworkRequest>(
                  (r) => r.queryParams == queryParams,
                ),
              ),
            )).called(1);
      });

      test('should include custom headers', () async {
        final headers = {'X-Custom-Header': 'value'};
        final response = {'data': []};

        when(() => mockNetworkClient.request<Map<String, dynamic>>(
              request: any(named: 'request'),
            )).thenAnswer((_) async => response);

        await dataSource.makeRequest(
          endpoint: '/api/users',
          method: NetworkMethod.get,
          headers: headers,
        );

        verify(() => mockNetworkClient.request<Map<String, dynamic>>(
              request: any(
                named: 'request',
                that: predicate<NetworkRequest>(
                  (r) => r.headers == headers,
                ),
              ),
            )).called(1);
      });

      test('should add encrypt flag to extra when encrypt is true', () async {
        final response = {'data': []};

        when(() => mockNetworkClient.request<Map<String, dynamic>>(
              request: any(named: 'request'),
            )).thenAnswer((_) async => response);

        await dataSource.makeRequest(
          endpoint: '/api/users',
          method: NetworkMethod.post,
          encrypt: true,
        );

        verify(() => mockNetworkClient.request<Map<String, dynamic>>(
              request: any(
                named: 'request',
                that: predicate<NetworkRequest>(
                  (r) => r.extra?['encrypt'] == true,
                ),
              ),
            )).called(1);
      });

      test('should rethrow NetworkException', () async {
        final exception = NetworkException(message: 'Network error');

        when(() => mockNetworkClient.request<Map<String, dynamic>>(
              request: any(named: 'request'),
            )).thenThrow(exception);

        expect(
          () => dataSource.makeRequest(
            endpoint: '/api/users',
            method: NetworkMethod.get,
          ),
          throwsA(isA<NetworkException>()),
        );
      });

      test('should wrap non-NetworkException in UnknownException', () async {
        final exception = Exception('Unexpected error');

        when(() => mockNetworkClient.request<Map<String, dynamic>>(
              request: any(named: 'request'),
            )).thenThrow(exception);

        expect(
          () => dataSource.makeRequest(
            endpoint: '/api/users',
            method: NetworkMethod.get,
          ),
          throwsA(isA<UnknownException>()),
        );
      });
    });

    group('downloadFile', () {
      test('should download file successfully', () async {
        final fileData = [1, 2, 3, 4, 5];
        final uint8List = Uint8List.fromList(fileData);

        when(() => mockNetworkClient.request<Uint8List>(
              request: any(named: 'request'),
            )).thenAnswer((_) async => uint8List);

        final result = await dataSource.downloadFile(
          endpoint: '/api/files/document.pdf',
        );

        expect(result, uint8List);
        verify(() => mockNetworkClient.request<Uint8List>(
              request: any(
                named: 'request',
                that: predicate<NetworkRequest>(
                  (r) => r.path == '/api/files/document.pdf' &&
                      r.method == NetworkMethod.get,
                ),
              ),
            )).called(1);
      });

      test('should throw UnknownException on download failure', () async {
        final exception = Exception('Download failed');

        when(() => mockNetworkClient.request<Uint8List>(
              request: any(named: 'request'),
            )).thenThrow(exception);

        expect(
          () => dataSource.downloadFile(endpoint: '/api/files/test.pdf'),
          throwsA(isA<UnknownException>()),
        );
      });
    });
  });
}

class MockNetworkClient extends Mock implements NetworkClient {
  @override
  Future<T> request<T>({
    required NetworkRequest request,
    T Function(dynamic response)? parser,
  }) async {
    return super.noSuchMethod(
      Invocation.method(#request, [], {
        #request: request,
        #parser: parser,
      }),
    );
  }
}
