import 'package:utils/permissions/enums.dart';
import 'package:utils/permissions/permission_exception.dart';
import 'package:permission_handler/permission_handler.dart' as handler;

/// Core contract for permission handling.
/// Any feature requiring permissions should depend on this interface.
abstract class PermissionService {
  /// Checks the current status of a permission without requesting it.
  Future<PermissionStatus> check(PermissionType permission);

  /// Requests a permission from the user.
  /// Returns the status after the request (granted, denied, etc.).
  Future<PermissionStatus> request(PermissionType permission);

  /// Checks if a permission is currently granted.
  Future<bool> isGranted(PermissionType permission);

  /// Checks if a permission is permanently denied (user must enable in settings).
  Future<bool> isPermanentlyDenied(PermissionType permission);

  /// Opens the app settings page where users can manually enable permissions.
  Future<void> openSettings();
}

/// Concrete implementation of [PermissionService] using the 'permission_handler' package.
class PermissionHandlerService implements PermissionService {
  /// Maps permission_handler's PermissionStatus to our custom PermissionStatus.
  PermissionStatus _mapStatus(handler.PermissionStatus status) {
    return switch (status) {
      handler.PermissionStatus.granted => PermissionStatus.granted,
      handler.PermissionStatus.denied => PermissionStatus.denied,
      handler.PermissionStatus.permanentlyDenied =>
        PermissionStatus.permanentlyDenied,
      handler.PermissionStatus.restricted => PermissionStatus.restricted,
      handler.PermissionStatus.limited => PermissionStatus.limited,
      handler.PermissionStatus.provisional => PermissionStatus.provisional,
    };
  }

  /// Converts our PermissionType enum to permission_handler's Permission.
  handler.Permission _getPermission(PermissionType permission) {
    return switch (permission) {
      PermissionType.camera => handler.Permission.camera,
      PermissionType.location => handler.Permission.location,
      PermissionType.storage => handler.Permission.storage,
      PermissionType.microphone => handler.Permission.microphone,
      PermissionType.contacts => handler.Permission.contacts,
      PermissionType.notifications => handler.Permission.notification,
    };
  }

  @override
  Future<PermissionStatus> check(PermissionType permission) async {
    try {
      final handlerPermission = _getPermission(permission);
      final status = await handlerPermission.status;
      return _mapStatus(status);
    } catch (e) {
      throw PermissionException(
        message: 'Failed to check permission status',
        permission: permission,
        originalError: e,
      );
    }
  }

  @override
  Future<PermissionStatus> request(PermissionType permission) async {
    try {
      final handlerPermission = _getPermission(permission);
      final status = await handlerPermission.request();
      return _mapStatus(status);
    } catch (e) {
      throw PermissionException(
        message: 'Failed to request permission',
        permission: permission,
        originalError: e,
      );
    }
  }

  @override
  Future<bool> isGranted(PermissionType permission) async {
    try {
      final handlerPermission = _getPermission(permission);
      return await handlerPermission.isGranted;
    } catch (e) {
      throw PermissionException(
        message: 'Failed to check if permission is granted',
        permission: permission,
        originalError: e,
      );
    }
  }

  @override
  Future<bool> isPermanentlyDenied(PermissionType permission) async {
    try {
      final handlerPermission = _getPermission(permission);
      return await handlerPermission.isPermanentlyDenied;
    } catch (e) {
      throw PermissionException(
        message: 'Failed to check if permission is permanently denied',
        permission: permission,
        originalError: e,
      );
    }
  }

  @override
  Future<void> openSettings() async {
    try {
      await handler.openAppSettings();
    } catch (e) {
      throw PermissionException(
        message: 'Failed to open app settings',
        originalError: e,
      );
    }
  }
}
