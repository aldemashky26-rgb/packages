import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/exceptions/app_exceptions.dart';

part 'page_state.freezed.dart';

/// Encapsulates the UI state of a page to enforce predictable state transitions.
@freezed
sealed class PageState<T> with _$PageState<T> {
  const factory PageState.init() = _Init<T>;

  const factory PageState.loading() = _Loading<T>;

  const factory PageState.success({required T data}) = _Success<T>;

  const factory PageState.empty() = _Empty<T>;

  /// Strictly demands an AppException, ensuring no generic Exceptions leak.
  const factory PageState.failure({required AppException exception}) =
      _Failure<T>;
}

extension PageStateEx<T> on PageState<T> {
  bool get isLoading => this is _Loading<T>;
  bool get isSuccess => this is _Success<T>;
  bool get isEmpty => this is _Empty<T>;
  bool get isFailure => this is _Failure<T>;
  bool get isInit => this is _Init<T>;
  bool get isNotFailure => !isFailure;

  /// Safely extracts data if the state is success, otherwise returns null.
  T? get dataOrNull => switch (this) {
    _Success(:final data) => data,
    _ => null,
  };

  /// Safely extracts the exception if the state is failure, otherwise null.
  AppException? get exceptionOrNull => switch (this) {
    _Failure(:final exception) => exception,
    _ => null,
  };

  /// Backward-compatible alias for existing consumers/tests.
  AppException? get exception => exceptionOrNull;

  /// Retrieves a formatted, user-facing error message based on the exception.
  String get errorMessage => switch (this) {
    _Failure(:final exception) => _formatException(exception),
    _ => '',
  };

  /// Single-purpose helper to exhaustively pattern match exception types.
  String _formatException(AppException ex) => switch (ex) {
    ValidationException e when e.fieldErrors.isNotEmpty =>
      e.fieldErrors.entries
          .map((entry) => '${entry.key}: ${entry.value.join(", ")}')
          .join('\n'),
    ValidationException e => e.message,
    AppException e => e.message, // Safely catches all other AppExceptions
  };

  R? mapException<R>({
    R Function(NoInternetException)? noInternet,
    R Function(UnauthenticatedException)? unauthenticated,
    R Function(ValidationException)? validation,
    R Function(ServerException)? server,
    R Function(NetworkException)? network,
    R Function(AppException)? orElse,
  }) {
    final ex = exceptionOrNull;
    if (ex == null) return null;
    return switch (ex) {
      NoInternetException e => noInternet?.call(e),
      UnauthenticatedException e => unauthenticated?.call(e),
      ValidationException e => validation?.call(e),
      ServerException e => server?.call(e),
      NetworkException e => network?.call(e),
      _ => orElse?.call(ex),
    };
  }
}
