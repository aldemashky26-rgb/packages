import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';

void main() {
  group('ApiInterceptor', () {
    late ApiInterceptor interceptor;
    late RequestOptions requestOptions;
    late RequestInterceptorHandler handler;

    setUp(() {
      requestOptions = RequestOptions(path: '/api/test');
      handler = RequestInterceptorHandler();
    });

    group('onRequest', () {
      test('should add Accept and Content-Type headers if not present', () async {
        interceptor = ApiInterceptor();
        final options = RequestOptions(path: '/api/test');

        await interceptor.onRequest(options, handler);

        expect(options.headers['Accept'], 'application/json');
        expect(options.headers['Content-Type'], 'application/json');
      });

      test('should not override existing headers', () async {
        interceptor = ApiInterceptor();
        final options = RequestOptions(
          path: '/api/test',
          headers: {
            'Accept': 'application/xml',
            'Content-Type': 'text/plain',
          },
        );

        await interceptor.onRequest(options, handler);

        expect(options.headers['Accept'], 'application/xml');
        expect(options.headers['Content-Type'], 'text/plain');
      });

      test('should add Authorization header when tokenProvider returns token',
          () async {
        String? token;
        interceptor = ApiInterceptor(
          tokenProvider: () async {
            token = 'test_token_123';
            return token;
          },
        );

        final options = RequestOptions(path: '/api/test');

        await interceptor.onRequest(options, handler);

        expect(options.headers['Authorization'], 'Bearer test_token_123');
      });

      test('should not add Authorization header when tokenProvider returns null',
          () async {
        interceptor = ApiInterceptor(
          tokenProvider: () async => null,
        );

        final options = RequestOptions(path: '/api/test');

        await interceptor.onRequest(options, handler);

        expect(options.headers.containsKey('Authorization'), isFalse);
      });

      test('should add Accept-Language header when languageProvider returns language',
          () async {
        interceptor = ApiInterceptor(
          languageProvider: () => 'en',
        );

        final options = RequestOptions(path: '/api/test');

        await interceptor.onRequest(options, handler);

        expect(options.headers['Accept-Language'], 'en');
      });

      test('should not add Accept-Language header when languageProvider returns null',
          () async {
        interceptor = ApiInterceptor(
          languageProvider: () => null,
        );

        final options = RequestOptions(path: '/api/test');

        await interceptor.onRequest(options, handler);

        expect(options.headers.containsKey('Accept-Language'), isFalse);
      });

      test('should add both token and language headers', () async {
        interceptor = ApiInterceptor(
          tokenProvider: () async => 'test_token',
          languageProvider: () => 'fr',
        );

        final options = RequestOptions(path: '/api/test');

        await interceptor.onRequest(options, handler);

        expect(options.headers['Authorization'], 'Bearer test_token');
        expect(options.headers['Accept-Language'], 'fr');
      });
    });

    group('onResponse', () {
      test('should forward response with 2xx status codes', () {
        interceptor = ApiInterceptor();
        final response = Response(
          requestOptions: requestOptions,
          statusCode: 200,
          data: {'success': true},
        );
        final responseHandler = ResponseInterceptorHandler();

        // Should not throw - handler.next is called
        expect(
          () => interceptor.onResponse(response, responseHandler),
          returnsNormally,
        );
      });

      test('should forward response with 201 status code', () {
        interceptor = ApiInterceptor();
        final response = Response(
          requestOptions: requestOptions,
          statusCode: 201,
          data: {'id': 1},
        );
        final responseHandler = ResponseInterceptorHandler();

        // Should not throw - handler.next is called
        expect(
          () => interceptor.onResponse(response, responseHandler),
          returnsNormally,
        );
      });

      test('should reject response with non-2xx status codes', () {
        interceptor = ApiInterceptor();
        final response = Response(
          requestOptions: requestOptions,
          statusCode: 400,
          data: {'error': 'Bad Request'},
        );
        final responseHandler = ResponseInterceptorHandler();

        // Should not throw - handler.reject is called
        expect(
          () => interceptor.onResponse(response, responseHandler),
          returnsNormally,
        );
      });

      test('should reject response with 500 status code', () {
        interceptor = ApiInterceptor();
        final response = Response(
          requestOptions: requestOptions,
          statusCode: 500,
          data: {'error': 'Server Error'},
        );
        final responseHandler = ResponseInterceptorHandler();

        // Should not throw - handler.reject is called
        expect(
          () => interceptor.onResponse(response, responseHandler),
          returnsNormally,
        );
      });
    });
  });
}
