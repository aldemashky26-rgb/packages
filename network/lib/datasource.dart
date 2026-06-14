import 'dart:typed_data';

import 'exceptions/app_exceptions.dart';
import 'interfaces/network_client.dart';
import 'models/network_request.dart';

/// A base class for app data sources handling network requests.
class BaseDataSource {
  final NetworkClient _networkClient;

  BaseDataSource(this._networkClient);

  /// Makes a network request based on the specified parameters.
  ///
  /// - [endpoint]: The endpoint of the API to be called.
  /// - [method]: The HTTP request method (GET, POST, etc.).
  /// - [data]: Optional data to be sent with the request (e.g., request body).
  /// - [headers]: Optional additional headers to be sent with the request.
  ///
  /// Returns a [Map<String, dynamic>] representing the response data,
  /// or `null` if the request fails.
  ///
  /// Throws a [NetworkException] if any errors occur during the request.
  Future<Map<String, dynamic>> makeRequest({
    //This Encrypts post data body
    bool encrypt = false,
    required String endpoint,
    required NetworkMethod method,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParams,
    List<NetworkFileInfo>? files,
    Map<String, String>? headers,
    Map<String, dynamic>? extra,
  }) async {
    // Add encryption flag to extra options
    final requestExtra = extra ?? <String, dynamic>{};
    if (encrypt) {
      requestExtra['encrypt'] = true;
    }

    final request = NetworkRequest(
      path: endpoint,
      method: method,
      body: data,
      queryParams: queryParams,
      headers: headers,
      files: files,
      extra: requestExtra,
    );

    try {
      return await _networkClient.request(request: request);
    } catch (e) {
      if (e is NetworkException) {
        rethrow;
      }
      throw UnknownException(message: e.toString(), error: e);
    }
  }

  Future<Uint8List> downloadFile({required String endpoint}) async {
    try {
      final request = NetworkRequest(path: endpoint, method: NetworkMethod.get);

      return await _networkClient.request<Uint8List>(request: request);
    } catch (e) {
      throw UnknownException(message: 'Download failed', error: e);
    }
  }
}
