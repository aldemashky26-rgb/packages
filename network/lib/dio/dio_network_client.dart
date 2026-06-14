import 'package:dio/dio.dart';

import '../exceptions/app_exceptions.dart';
import '../interfaces/network_client.dart';
import '../models/network_request.dart';

/// Concrete implementation of NetworkClient using Dio.
class DioNetworkClient implements NetworkClient {
  late final Dio _dio;

  DioNetworkClient({required Dio dio}) : _dio = dio;

  @override
  Future<T> request<T>({
    required NetworkRequest request,
    T Function(dynamic response)? parser,
  }) async {
    try {
      // 1. Prepare Headers & Options
      final options = await _getOptions(request);

      // 2. Prepare Body (Handle Multipart vs JSON)
      dynamic data = request.body;
      if (request.isMultipart) {
        data = await _prepareMultipartData(
          request.body as Map<String, dynamic>?,
          request.files!,
        );
      }

      // 3. Execute Request
      final response = await _dio.request<dynamic>(
        request.path,
        data: data,
        queryParameters: request.queryParams,
        options: options,
      );

      // 4. Parse Response
      if (parser != null) {
        return parser(response.data);
      }
      return response.data as T;
    } on DioException catch (e) {
      // 5. Handle Dio Specific Errors -> Standard NetworkException
      throw _handleDioError(e);
    } catch (e) {
      throw UnknownException(message: 'Unexpected error: $e', error: e);
    }
  }

  /// Constructs Dio Options based on the abstract NetworkRequest
  Future<Options> _getOptions(NetworkRequest request) async {
    final headers = request.headers ?? {};

    return Options(
      method: request.method.name.toUpperCase(),
      headers: headers,
      contentType: request.isMultipart
          ? 'multipart/form-data'
          : Headers.jsonContentType,
      extra: request.extra,
    );
  }

  /// Converts abstract file list to Dio FormData
  Future<FormData> _prepareMultipartData(
    Map<String, dynamic>? body,
    List<NetworkFileInfo> files,
  ) async {
    final map = body ?? {};
    final formData = FormData.fromMap(map);

    for (var fileInfo in files) {
      final multipartFile = await MultipartFile.fromFile(
        fileInfo.file.path,
        filename: fileInfo.fileName ?? fileInfo.file.path.split('/').last,
      );
      formData.files.add(MapEntry(fileInfo.fieldName, multipartFile));
    }
    return formData;
  }

  /// Centralized Error Mapping
  NetworkException _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutException();
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final data = error.response?.data;

        // Check if this is a validation error (message is a Map with field errors)
        if (data is Map<String, dynamic> &&
            data['message'] is Map<String, dynamic>) {
          final messageMap = data['message'] as Map<String, dynamic>;
          final fieldErrors = <String, List<String>>{};

          // Parse field errors from the message map
          messageMap.forEach((field, errors) {
            if (errors is List) {
              fieldErrors[field] = errors.map((e) => e.toString()).toList();
            } else if (errors is String) {
              fieldErrors[field] = [errors];
            }
          });

          return ValidationException(
            fieldErrors: fieldErrors,
            message: 'Validation failed',
            statusCode: statusCode ?? 422,
          );
        }

        String msg =
            (data?['message'] as String?) ?? error.message ?? 'Unknown Error';

        if (statusCode == 401) return UnauthenticatedException();
        if (statusCode != null && statusCode >= 500) {
          return ServerException(code: statusCode);
        }

        return NetworkException(
          message: msg,
          statusCode: statusCode,
          error: data,
        );
      case DioExceptionType.connectionError:
        return NoInternetException();
      default:
        return UnknownException(message: 'Something went wrong', error: error);
    }
  }
}
