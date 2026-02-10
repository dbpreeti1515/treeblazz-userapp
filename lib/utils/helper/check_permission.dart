import 'package:permission_handler/permission_handler.dart';

class PermissionManager {
  static Future<bool> checkStoragePermission() async {
    PermissionStatus status = await Permission.storage.status;
    if (status.isGranted) {
      return true;
    } else {
      PermissionStatus permissionStatus = await Permission.storage.request();
      return permissionStatus.isGranted;
    }
  }
}
