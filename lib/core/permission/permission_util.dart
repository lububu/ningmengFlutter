import 'dart:io';

import 'package:permission_handler/permission_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';

class PermissionUtil {
  static Future<bool> hasPermission(Permission permission) async {
    final newPermission = await _changeLowerPermission(permission);
    return await newPermission.status.isGranted;
  }

  ///获取是什么状态 1授权 2拒绝 3永久拒绝
  static Future<int> hasPermissionState(Permission permission) async {
    PermissionStatus cameraStatus = await permission.status;
    switch (cameraStatus) {
      case PermissionStatus.denied:
        return 2;
      case PermissionStatus.granted:
        return 1;
      case PermissionStatus.permanentlyDenied:
        return 3;
      default:
        return 2;
    }
  }

  static Future<bool> hasPermissions(List<Permission> permissions) async {
    final newPermissions = await _changeLowerPermissions(permissions);
    var isGranted = true;
    for (var item in newPermissions) {
      isGranted = await item.status.isGranted;
      if (!isGranted) {
        break;
      }
    }
    return isGranted;
  }

  static Future<bool> invokePermission(Permission permission) async {
    final newPermission = await _changeLowerPermission(permission);
    var status = await newPermission.status;
    if (!status.isGranted) {
      await newPermission.request();
      status = await newPermission.status;
      if (status.isGranted) {
        // 权限已授权
        return true;
      } else {
        // 权限请求被拒绝
        return false;
      }
    } else {
      // 权限已授权
      return true;
    }
  }

  static Future<bool> timeInvokePermission(
      Permission permission, {
        void Function(int timeMs)? onTime,
      }) async {
    final stopwatch = Stopwatch()..start();
    try {
      final newPermission = await _changeLowerPermission(permission);
      var status = await newPermission.status;
      if (!status.isGranted) {
        await newPermission.request();
        status = await newPermission.status;
      }
      return status.isGranted;
    } finally {
      stopwatch.stop();
      if (onTime != null) {
        onTime(stopwatch.elapsedMilliseconds);
      }
    }
  }

  static Future<Map<Permission, bool>> timeInvokePermissions(
      List<Permission> permissions, {
        void Function(int timeMs)? onTime,
      }) async {
    final stopwatch = Stopwatch()..start();
    try {
      final newPermissions = await _changeLowerPermissions(permissions);

      bool needRequest = false;
      for (final permission in newPermissions) {
        if (!(await permission.status.isGranted)) {
          needRequest = true;
          break;
        }
      }

      Map<Permission, PermissionStatus> statuses = {};
      if (needRequest) {
        statuses = await newPermissions.request();
      } else {
        for (final permission in newPermissions) {
          statuses[permission] = await permission.status;
        }
      }

      final result = statuses.map((permission, status) =>
          MapEntry(permission, status.isGranted)
      );

      return result;
    } finally {
      stopwatch.stop();
      if (onTime != null) {
        onTime(stopwatch.elapsedMilliseconds);
      }
    }
  }

  static Future<bool> invokePermissions(List<Permission> permissions) async {
    final newPermissions = await _changeLowerPermissions(permissions);
    Map<Permission, PermissionStatus> statuses = await newPermissions.request();
    return statuses.containsValue(PermissionStatus.denied);
  }

  /// 处理低版本的权限
  static Future<Permission> _changeLowerPermission(
      Permission permission) async {
    return permission;
  }

  /// 处理低版本的权限
  static Future<List<Permission>> _changeLowerPermissions(
      List<Permission> permissions) async {
    return permissions;
  }
}
