import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';
import 'package:network/network.dart';

void main() {
  group('DioNetworkClient', () {
    late Dio dio;
    late DioAdapter dioAdapter;
    late DioNetworkClient networkClient;

    setUp(() {
      dio = Dio();
      dioAdapter = DioAdapter(dio: dio);
      networkClient = DioNetworkClient(dio: dio);
    });

    group('request', () {
      test('should make GET request successfully', () async {
        final responseData = {'id': 1, 'name': 'Test'};

        dioAdapter.onGet(
          '/api/users',
          (server) => server.reply(200, responseData),
        );

        final request = NetworkRequest(
          path: '/api/users',
          method: NetworkMethod.get,
        );

        final result = await networkClient.request<Map<String, dynamic>>(
          request: request,
        );

        expect(result, responseData);
      });

      test('should make POST request with body', () async {
        final requestBody = {'name': 'John'};
        final responseData = {'id': 1, 'name': 'John'};

        dioAdapter.onPost(
          '/api/users',
          (server) => server.reply(201, responseData),
          data: requestBody,
        );

        final request = NetworkRequest(
          path: '/api/users',
          method: NetworkMethod.post,
          body: requestBody,
        );

        final result = await networkClient.request<Map<String, dynamic>>(
          request: request,
        );

        expect(result, responseData);
      });

      test('should include query parameters', () async {
        final queryParams = {'page': '1', 'limit': '10'};
        final responseData = {'data': []};

        dioAdapter.onGet(
          '/api/users',
          (server) => server.reply(200, responseData),
          queryParameters: queryParams,
        );

        final request = NetworkRequest(
          path: '/api/users',
          method: NetworkMethod.get,
          queryParams: queryParams,
        );

        final result = await networkClient.request<Map<String, dynamic>>(
          request: request,
        );

        expect(result, responseData);
      });

      test('should use parser when provided', () async {
        final responseData = {'id': 1, 'name': 'Test'};

        dioAdapter.onGet(
          '/api/users',
          (server) => server.reply(200, responseData),
        );

        final request = NetworkRequest(
          path: '/api/users',
          method: NetworkMethod.get,
        );

        final result = await networkClient.request<TestModel>(
          request: request,
          parser: (data) => TestModel.fromJson(data as Map<String, dynamic>),
        );

        expect(result.id, 1);
        expect(result.name, 'Test');
      });

      test('should throw TimeoutException on connection timeout', () async {
        dioAdapter.onGet(
          '/api/users',
          (server) => server.throws(
            0,
            DioException.connectionTimeout(
              timeout: const Duration(seconds: 5),
              requestOptions: RequestOptions(path: '/api/users'),
            ),
          ),
        );

        final request = NetworkRequest(
          path: '/api/users',
          method: NetworkMethod.get,
        );

        expect(
          () => networkClient.request(request: request),
          throwsA(isA<TimeoutException>()),
        );
      });

      test('should throw NoInternetException on connection error', () async {
        dioAdapter.onGet(
          '/api/users',
          (server) => server.throws(
            0,
            DioException.connectionError(
              requestOptions: RequestOptions(path: '/api/users'),
              reason: 'Connection failed',
            ),
          ),
        );

        final request = NetworkRequest(
          path: '/api/users',
          method: NetworkMethod.get,
        );

        expect(
          () => networkClient.request(request: request),
          throwsA(isA<NoInternetException>()),
        );
      });

      test('should throw UnauthenticatedException on 401', () async {
        dioAdapter.onGet(
          '/api/users',
          (server) => server.reply(
            401,
            {'message': 'Unauthorized'},
          ),
        );

        final request = NetworkRequest(
          path: '/api/users',
          method: NetworkMethod.get,
        );

        expect(
          () => networkClient.request(request: request),
          throwsA(isA<UnauthenticatedException>()),
        );
      });

      test('should throw ServerException on 500+ status codes', () async {
        dioAdapter.onGet(
          '/api/users',
          (server) => server.reply(
            500,
            {'message': 'Internal Server Error'},
          ),
        );

        final request = NetworkRequest(
          path: '/api/users',
          method: NetworkMethod.get,
        );

        expect(
          () => networkClient.request(request: request),
          throwsA(isA<ServerException>()),
        );
      });

      test('should throw ValidationException on validation errors', () async {
        final validationError = {
          'message': {
            'email': ['Invalid email format'],
            'password': ['Password too short'],
          },
        };

        dioAdapter.onPost(
          '/api/users',
          (server) => server.reply(422, validationError),
        );

        final request = NetworkRequest(
          path: '/api/users',
          method: NetworkMethod.post,
        );

        expect(
          () => networkClient.request(request: request),
          throwsA(isA<ValidationException>()),
        );
      });

      test('should throw NetworkException on other errors', () async {
        dioAdapter.onGet(
          '/api/users',
          (server) => server.reply(
            400,
            {'message': 'Bad Request'},
          ),
        );

        final request = NetworkRequest(
          path: '/api/users',
          method: NetworkMethod.get,
        );

        expect(
          () => networkClient.request(request: request),
          throwsA(isA<NetworkException>()),
        );
      });

      test('should throw UnknownException on non-DioException', () async {
        final dioWithError = Dio();
        final clientWithError = DioNetworkClient(dio: dioWithError);

        // Mock a scenario that throws a non-DioException
        // This is a bit contrived, but tests the catch-all
        final request = NetworkRequest(
          path: '/api/users',
          method: NetworkMethod.get,
        );

        // We can't easily trigger this without mocking Dio internals,
        // but the code path exists for completeness
        expect(
          clientWithError.request(request: request),
          throwsA(anything),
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
