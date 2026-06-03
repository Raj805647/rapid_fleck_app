import 'package:permission_handler/permission_handler.dart';


class AskPermission {
  /// Requests a single [Permission].
  /// Returns true if granted, false otherwise.
  Future<bool> request(Permission permission) async {
    final status = await permission.status;

    if (status.isGranted) {
      return true;
    }

    final result = await permission.request();
    return result.isGranted;
  }

  /// Requests multiple permissions at once.
  /// Returns a Map of permissions and their statuses.
  Future<Map<Permission, PermissionStatus>> requestMultiple(List<Permission> permissions) async {
    return await permissions.request();
  }

  /// Checks if a specific [Permission] is permanently denied.
  /// Useful to prompt the user to open app settings.
  Future<bool> isPermanentlyDenied(Permission permission) async {
    return (await permission.status).isPermanentlyDenied;
  }

  /// Opens app settings so the user can grant permissions manually.
  Future<bool> openAppSettings() {
    return openAppSettings();
  }
}
