import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_image_gallery_saver/flutter_image_gallery_saver.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/utils/utils.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../core/permission/permission_util.dart';
import '../../../dialog/public_dialog.dart';
import '../../../utils/text_input_limit.dart';
import '../logic.dart';

///mi圈
class MiImgWidget extends StatefulWidget {
  String url;

  MiImgWidget(
    this.url,
  );

  @override
  State<StatefulWidget> createState() {
    return MiImageState();
  }
}

class MiImageState extends State<MiImgWidget> with TickerProviderStateMixin {
  final PhoneLogic logic = Get.put(PhoneLogic());

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: EdgeInsets.only(top: 15.w, left: 19.w, right: 19.w, bottom: 72.w),
      child: Stack(
        children: [
          AnimatedOpacity(
            opacity: 1,
            duration: const Duration(milliseconds: 300),
            child: Stack(
              alignment: Alignment.center,
              children: [
                buildStatusBar(),
                Center(
                  child: Container(
                    constraints:
                        BoxConstraints(maxWidth: 187.w, maxHeight: 187.w),
                    alignment: Alignment.center,
                    child: CachedNetworkImage(imageUrl: widget.url),
                  ),
                ),
                Positioned(
                  right: 21.w,
                  bottom: 57.w,
                  child: GestureDetector(
                    onTap: () {
                      _saveImage();
                      Future.microtask(() {

                      });
                    },
                    child: Image.asset(
                      width: 38.w,
                      height: 41.w,
                      assetPath("mi_download.webp"),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  ///将链接代表的gif图，保存到相册
  _saveImage() async {
    print("开始保存图片");
    final file = await DefaultCacheManager().getSingleFile(widget.url);
    if (!await file.exists()) {
      MyToastUtil.showFormalToast("下载图片失败拉");
      return;
    }
    saveImageToAlbum(file.path);
  }

  /// 保存截图到相册
  static Future<void> saveImageToAlbum(String path) async {
    if (Platform.isIOS) {
      final permissionResult =
          await PermissionUtil.invokePermission(Permission.photos);
      if (permissionResult) {
        _save(path);
        return;
      }
      final permissionResult1 =
      await PermissionUtil.invokePermission(Permission.photosAddOnly);
      if (permissionResult1) {
        _save(path);
        return;
      }
    } else {
      Permission permission;
      final deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        permission = Permission.photos;
      } else {
        permission = Permission.storage;
      }

      showPublicPermissionDialog(
          Get.context!, '“Mika”想访问你的相册以用于保存图片', '', '', false, () {}, () {});

      int permissionMilliseconds = 0;
      final isGranted = await PermissionUtil.timeInvokePermission(
        permission,
        onTime: (time) => permissionMilliseconds = time,
      );
      if (isGranted) {
        closePublicPermissionDialog();
        _save(path);
      } else {
        if (permissionMilliseconds < 500) {
          showPublicPermissionDialog(
              Get.context!, '“Mika”想访问你的相册以用于保存图片', '不允许', '去设置', true, () {},
              () {
            if (Platform.isIOS) {
              SettingManager.openAppSettings();
            }
            if (Platform.isAndroid) {
              openAppSettings();
            }
          }).then((_) {
            closePublicPermissionDialog();
          });
        } else {
          closePublicPermissionDialog();
          MyToastUtil.showFormalToast('获取权限失败辣~');
        }
      }
    }
  }

  static Future<void> _save(String imagePath) async {
    print("保存");
    try {
      await FlutterImageGallerySaver.saveFile(imagePath);
      MyToastUtil.showFormalToast('保存成功辣~');
    } catch (e) {
      MyToastUtil.showFormalToast('保存失败');
    }
  }

  Widget buildStatusBar() {
    return Positioned(
      left: 6.w,
      top: 15.w,
      child: GestureDetector(
        onTap: () {
          logic.backPress();
        },
        child: Container(
          padding: EdgeInsets.all(5.w),
          child: Image.asset(
            width: 24.w,
            height: 24.w,
            fit: BoxFit.fill,
            assetPath("phone_back_icon.png"),
          ),
        ),
      ),
    );
  }
}
