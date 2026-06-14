import 'package:network/exceptions/app_exceptions.dart';

import 'page_state.dart';
import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_result.freezed.dart';

/// Result wrapper for API responses
@freezed
class ApiResult<T> with _$ApiResult<T> {
  const factory ApiResult.success({required T data}) = Success<T>;

  const factory ApiResult.failure({required AppException exception}) =
      Failure<T>;
}

extension ApiResultX<T> on ApiResult<T> {
  bool get isSuccess => this is Success;

  bool get isFailure => this is Failure;

  Failure<T> get failure => this as Failure<T>;

  Failure<T>? get maybeFailure =>
      this is Failure<T> ? this as Failure<T> : null;

  T? get data => (this as Success).data as T?;

  AppException get exception => (this as Failure<T>).exception;

  PageState<T> toPageState({
    T Function(T data)? successMapper,
    ValueChanged<AppException>? failureMapper,
  }) => when(
    success: (data) {
      return PageState.success(
        data: successMapper != null ? successMapper(data) : data,
      );
    },
    failure: (e) {
      failureMapper?.call(e);
      return PageState<T>.failure(exception: e);
    },
  );

  Future<ApiResult<T>> whenBot({
    FutureOr<void> Function(T)? success,
    FutureOr<void> Function(AppException)? failure,
  }) => when(
    success: (data) async {
      await success?.call(data);
      return ApiResult.success(data: data);
    },
    failure: (e) async {
      failure?.call(e);
      return ApiResult<T>.failure(exception: e);
    },
  );
}

extension ApiResultEx on Iterable<ApiResult<dynamic>> {
  ApiResult<T>? mayBeOnFailure<T>() {
    for (final r in this) {
      var maybeFailure = r.maybeWhen(
        orElse: () => false,
        failure: (exception) {
          return true;
        },
      );
      if (maybeFailure) {
        return ApiResult<T>.failure(exception: (r as Failure).exception);
      }
    }
    return null;
  }
}

/// Wraps an async operation and converts it to an [ApiResult]
///
/// Handles exceptions and converts them to appropriate [Exception] types
Future<ApiResult<T>> toApiResult<T>(
  FutureOr<T> Function() call, {
  FutureOr<void> Function(T data)? onSuccess,
  FutureOr<void> Function(AppException e)? onFailure,
}) async {
  late ApiResult<T> result;
  try {
    final data = await call();
    result = ApiResult.success(data: data);
    await onSuccess?.call(data);
  } catch (e, s) {
    log("${e.toString()}\n${s.toString()}");

    // Normalize unexpected errors into an AppException for consistent handling.
    final safeException = e is AppException
        ? e
        : UnknownException(message: e.toString(), error: e);

    result = ApiResult.failure(exception: safeException);
    await onFailure?.call(safeException);
  }

  return result;
}
