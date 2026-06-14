import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';

void main() {
  group('ApiResult', () {
    group('Success', () {
      test('should create success result', () {
        const result = ApiResult.success(data: 'test');
        expect(result, isA<Success<String>>());
      });

      test('isSuccess should return true', () {
        const result = ApiResult.success(data: 'test');
        expect(result.isSuccess, isTrue);
        expect(result.isFailure, isFalse);
      });

      test('data should return the data', () {
        const result = ApiResult.success(data: 'test');
        expect(result.data, 'test');
      });

      test('when should call success callback', () {
        const result = ApiResult.success(data: 'test');
        var called = false;

        result.when(
          success: (data) {
            expect(data, 'test');
            called = true;
          },
          failure: (_) => fail('Should not call failure'),
        );

        expect(called, isTrue);
      });
    });

    group('Failure', () {
      test('should create failure result', () {
        final exception = NetworkException(message: 'Error');
        final result = ApiResult.failure(exception: exception);
        expect(result, isA<Failure<String>>());
      });

      test('isFailure should return true', () {
        final exception = NetworkException(message: 'Error');
        final result = ApiResult.failure(exception: exception);
        expect(result.isFailure, isTrue);
        expect(result.isSuccess, isFalse);
      });

      test('exception should return the exception', () {
        final exception = NetworkException(message: 'Error');
        final result = ApiResult.failure(exception: exception);
        expect(result.exception, exception);
      });

      test('when should call failure callback', () {
        final exception = NetworkException(message: 'Error');
        final result = ApiResult.failure(exception: exception);
        var called = false;

        result.when(
          success: (_) => fail('Should not call success'),
          failure: (e) {
            expect(e, exception);
            called = true;
          },
        );

        expect(called, isTrue);
      });
    });

    group('ApiResultX extension', () {
      test('maybeFailure should return failure when it is failure', () {
        final exception = NetworkException(message: 'Error');
        final result = ApiResult.failure(exception: exception);
        expect(result.maybeFailure, isNotNull);
        expect(result.maybeFailure?.exception, exception);
      });

      test('maybeFailure should return null when it is success', () {
        const result = ApiResult.success(data: 'test');
        expect(result.maybeFailure, isNull);
      });

      test('toPageState should convert success to PageState.success', () {
        const result = ApiResult.success(data: 'test');
        final pageState = result.toPageState();

        expect(pageState.isSuccess, isTrue);
        expect(pageState.data, 'test');
      });

      test('toPageState should convert failure to PageState.failure', () {
        final exception = NetworkException(message: 'Error');
        final result = ApiResult.failure(exception: exception);
        final pageState = result.toPageState();

        expect(pageState.isFailure, isTrue);
        expect(pageState.exception, exception);
      });

      test('toPageState should apply successMapper', () {
        const result = ApiResult.success(data: 5);
        final pageState = result.toPageState(
          successMapper: (data) => data * 2,
        );

        expect(pageState.data, 10);
      });

      test('toPageState should call failureMapper', () {
        final exception = NetworkException(message: 'Error');
        final result = ApiResult.failure(exception: exception);
        var mapperCalled = false;

        result.toPageState(
          failureMapper: (e) {
            expect(e, exception);
            mapperCalled = true;
          },
        );

        expect(mapperCalled, isTrue);
      });

      test('whenBot should return success result after success callback', () async {
        const result = ApiResult.success(data: 'test');
        var callbackCalled = false;

        final newResult = await result.whenBot(
          success: (data) async {
            expect(data, 'test');
            callbackCalled = true;
          },
        );

        expect(callbackCalled, isTrue);
        expect(newResult.isSuccess, isTrue);
        expect(newResult.data, 'test');
      });

      test('whenBot should return failure result after failure callback', () async {
        final exception = NetworkException(message: 'Error');
        final result = ApiResult.failure(exception: exception);
        var callbackCalled = false;

        final newResult = await result.whenBot(
          failure: (e) async {
            expect(e, exception);
            callbackCalled = true;
          },
        );

        expect(callbackCalled, isTrue);
        expect(newResult.isFailure, isTrue);
        expect(newResult.exception, exception);
      });
    });

    group('toApiResult helper', () {
      test('should return success when call succeeds', () async {
        final result = await toApiResult(() async => 'test');

        expect(result.isSuccess, isTrue);
        expect(result.data, 'test');
      });

      test('should return failure when call throws NetworkException', () async {
        final exception = NetworkException(message: 'Error');
        final result = await toApiResult(() async => throw exception);

        expect(result.isFailure, isTrue);
        expect(result.exception, exception);
      });

      test('should wrap non-NetworkException in UnknownException', () async {
        final result = await toApiResult(() async => throw Exception('Error'));

        expect(result.isFailure, isTrue);
        expect(result.exception, isA<UnknownException>());
      });

      test('should call onSuccess callback', () async {
        var callbackCalled = false;
        final result = await toApiResult(
          () async => 'test',
          onSuccess: (data) async {
            expect(data, 'test');
            callbackCalled = true;
          },
        );

        expect(callbackCalled, isTrue);
        expect(result.isSuccess, isTrue);
      });

      test('should call onFailure callback', () async {
        final exception = NetworkException(message: 'Error');
        var callbackCalled = false;

        final result = await toApiResult(
          () async => throw exception,
          onFailure: (e) async {
            expect(e, exception);
            callbackCalled = true;
          },
        );

        expect(callbackCalled, isTrue);
        expect(result.isFailure, isTrue);
      });
    });
  });

  group('PageState', () {
    group('init', () {
      test('should create init state', () {
        const state = PageState.init();
        expect(state.isInit, isTrue);
        expect(state.isLoading, isFalse);
        expect(state.isSuccess, isFalse);
        expect(state.isEmpty, isFalse);
        expect(state.isFailure, isFalse);
      });
    });

    group('loading', () {
      test('should create loading state', () {
        const state = PageState.loading();
        expect(state.isLoading, isTrue);
        expect(state.isInit, isFalse);
      });
    });

    group('success', () {
      test('should create success state', () {
        const state = PageState.success(data: 'test');
        expect(state.isSuccess, isTrue);
        expect(state.data, 'test');
        expect(state.dataOrNull, 'test');
      });
    });

    group('empty', () {
      test('should create empty state', () {
        const state = PageState.empty();
        expect(state.isEmpty, isTrue);
        expect(state.isInit, isFalse);
      });
    });

    group('failure', () {
      test('should create failure state', () {
        final exception = NetworkException(message: 'Error');
        final state = PageState.failure(exception: exception);
        expect(state.isFailure, isTrue);
        expect(state.exception, exception);
        expect(state.exceptionOrNull, exception);
      });
    });

    group('PageStateEx extension', () {
      test('isNotFailure should return true when not failure', () {
        const state = PageState.success(data: 'test');
        expect(state.isNotFailure, isTrue);
      });

      test('isNotFailure should return false when failure', () {
        final exception = NetworkException(message: 'Error');
        final state = PageState.failure(exception: exception);
        expect(state.isNotFailure, isFalse);
      });

      test('dataOrNull should return null when not success', () {
        const state = PageState.init();
        expect(state.dataOrNull, isNull);
      });

      test('exceptionOrNull should return null when not failure', () {
        const state = PageState.success(data: 'test');
        expect(state.exceptionOrNull, isNull);
      });
    });
  });
}
