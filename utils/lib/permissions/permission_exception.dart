import 'enums.dart';

/// Exception thrown when permission operations fail.
class PermissionException implements Exception {
  final String message;
  final PermissionType? permission;
  final dynamic originalError;

  PermissionException({
    required this.message,
    this.permission,
    this.originalError,
  });

  @override
  String toString() =>
      'PermissionException: $message${permission != null ? ' (${permission!.name})' : ''}';
}
