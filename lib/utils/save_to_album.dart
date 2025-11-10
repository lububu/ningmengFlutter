import 'dart:io';
import 'dart:typed_data';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_image_gallery_saver/flutter_image_gallery_saver.dart';
import 'package:get/get.dart';
import 'package:mika/utils/text_input_limit.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../core/permission/permission_util.dart';
import '../core/utils/my_toast_util.dart';
import '../dialog/public_dialog.dart';

class SaveToAlbum {
  static Future<String?> saveImageToPrivateDir(Uint8List imageData,
      {String fileName = 'image'}) async {
    try {
      // 1. 获取应用私有目录
      final Directory appDir = await getApplicationDocumentsDirectory();
      final String savePath = '${appDir.path}/private_images';

      // 2. 创建目标文件夹（如果不存在）
      final Directory saveDir = Directory(savePath);
      if (!await saveDir.exists()) {
        await saveDir.create(recursive: true);

        // 3. 创建.nomedia文件阻止系统扫描
        final File nomediaFile = File('${saveDir.path}/.nomedia');
        await nomediaFile.writeAsString('');
      }

      // 4. 生成唯一文件名
      final String filePath =
          '$savePath/${fileName}_${DateTime.now().millisecondsSinceEpoch}.png';

      // 5. 写入图片数据
      final File imageFile = File(filePath);
      await imageFile.writeAsBytes(imageData);

      return filePath;
    } catch (e) {
      print('保存失败: $e');
      return null;
    }
  }

  /// 保存截图到相册
  static Future<void> onSaveScreenshot(
      BuildContext context, Uint8List imageBytes,{bool needBack = false}) async {
    if (context == null) {
      return;
    }

    if (Platform.isIOS) {
      final permissionResult =
      await PermissionUtil.invokePermission(Permission.photos);
      if (permissionResult) {
        _save(imageBytes,needBack: needBack);
        return;
      }
      final permissionResult1 =
      await PermissionUtil.invokePermission(Permission.photosAddOnly);
      if (permissionResult1) {
        _save(imageBytes,needBack: needBack);
        return;
      }

    }else{
      Permission permission;
      final deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      if(androidInfo.version.sdkInt >= 33){
        permission = Permission.photos;
      }else{
        permission = Permission.storage;
      }

      showPublicPermissionDialog(
          Get.context!, '“Mika”想访问你的相册以用于保存图片', '', '', false, () {}, () {});

      int permissionMilliseconds = 0;
      final isGranted = await PermissionUtil.timeInvokePermission(
        permission,
        onTime: (time) => permissionMilliseconds = time,
      );
      if(isGranted){
        closePublicPermissionDialog();
        _save(imageBytes,needBack: needBack);
      }else {
        if (permissionMilliseconds < 500) {
          showPublicPermissionDialog(
              Get.context!, '为正常使用该功能，请前往系统设置中获取相册权限', '不允许', '去设置', true, () {
          }, () {
            if (Platform.isIOS) {
              SettingManager.openAppSettings();
            }
            if (Platform.isAndroid) {
              openAppSettings();
            }

          }).then((_){
            closePublicPermissionDialog();
          });
        } else {
          closePublicPermissionDialog();
          MyToastUtil.showFormalToast('获取权限失败辣~');
        }
      }
    }
  }

  static Future<void> _save(Uint8List imageBytes,{bool needBack = true}) async {
    // 保存到相册
    /*final result = await ImageGallerySaver.saveImage(imageBytes);
    if (result['isSuccess'] == true) {
      MyToastUtil.showFormalToast('保存成功辣~');
    } else {
      MyToastUtil.showFormalToast('保存失败');
    }*/

    try {
      await FlutterImageGallerySaver.saveImage(imageBytes);
      MyToastUtil.showFormalToast('保存成功');
    } catch (e) {
      MyToastUtil.showFormalToast('保存失败');
    }
    if (needBack) {
      await Future.delayed(const Duration(milliseconds: 2000));
      Get.back();
    }

  }

  static Future<void> save(Uint8List imageBytes) async {
    try {
      await FlutterImageGallerySaver.saveImage(imageBytes);
    } catch (e) {
      MyToastUtil.showFormalToast('保存失败');
    }
  }

  /// 保存网络图片到相册
  /*static Future<void> saveNetworkImg(String imgUrl, String tipStr) async {
    try {
      var response = await Dio().get(imgUrl, options: Options(responseType: ResponseType.bytes));
      await FlutterImageGallerySaver.saveImage(Uint8List.fromList(response.data),);
      MyToastUtil.showFormalToast(tipStr);
    } catch (e) {
      MyToastUtil.showFormalToast('保存失败');
    }
  }*/
  static Future<void> saveNetworkImg(String imgUrl, String tipStr, {Function(bool success, Exception? e)? onComplete}) async {
    try {
      var response = await Dio().get(imgUrl, options: Options(responseType: ResponseType.bytes));
      await FlutterImageGallerySaver.saveImage(Uint8List.fromList(response.data));
      MyToastUtil.showFormalToast(tipStr);
      if (onComplete != null) onComplete(true, null);
    } catch (e) {
      MyToastUtil.showFormalToast('保存失败');
      if (onComplete != null) onComplete(false, e is Exception ? e : Exception(e));
    }
  }
}
