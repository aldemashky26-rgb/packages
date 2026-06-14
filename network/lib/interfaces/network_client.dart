import 'package:network/models/network_request.dart';

/// Interface for providing Authentication Tokens.
/// Implement this in your Auth Repository or Storage Service.
abstract class AuthTokenProvider {
  Future<String?> getAccessToken();
}

/// The Core Contract.
/// Your repositories will depend on THIS, not on Dio.
abstract class NetworkClient {
  /// Generic request handler.
  /// [T] is the expected return type.
  /// [parser] is a function to convert the JSON (Map) to your Model [T].
  Future<T> request<T>({
    required NetworkRequest request,
    T Function(dynamic response)? parser,
  });
}
