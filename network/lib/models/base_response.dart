class BaseResponse<T> {
  final bool success;
  final String? message;
  final T? data;

  BaseResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory BaseResponse.fromJson(
    Map<String, dynamic> json, [
    T Function(Object? json)? fromJsonT,
  ]) => BaseResponse(
    success: json['success'] as bool? ?? false,
    message: json['message'] as String?,
    data: fromJsonT != null ? fromJsonT(json['data']) : json['data'] as T?,
  );
}
