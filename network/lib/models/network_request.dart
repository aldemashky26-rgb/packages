import 'dart:io';

/// HTTP Methods
enum NetworkMethod { get, post, put, patch, delete }

/// Helper class for file uploads to keep it abstract
class NetworkFileInfo {
  final String fieldName;
  final File file;
  final String? fileName;

  NetworkFileInfo({required this.fieldName, required this.file, this.fileName});
}

/// A generic configuration for a network request.
/// This decouples the request details from the underlying library.
class NetworkRequest {
  final String path;
  final NetworkMethod method;
  final Map<String, dynamic>? queryParams;
  final Map<String, dynamic>? headers;
  final dynamic body;

  /// List of files to upload. Key = field name, Value = file path.
  final List<NetworkFileInfo>? files;

  /// Extra options for the request (e.g. flags for interceptors)
  final Map<String, dynamic>? extra;

  /// Helper to identify if this is a multipart request
  bool get isMultipart => files != null && files!.isNotEmpty;

  NetworkRequest({
    required this.path,
    required this.method,
    this.queryParams,
    this.headers,
    this.body,
    this.files,
    this.extra,
  });
}
