import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/dialog/version/version_util.dart';
import 'package:mika/utils/utils.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:plugin_ttad/plugin_ttad_platform_interface.dart';
import 'package:screenshot/screenshot.dart';

import '../core/permission/permission_util.dart';
import '../core/utils/my_toast_util.dart';
import '../utils/save_to_album.dart';
import '../utils/text_input_limit.dart';

class MarketingVideoNumberDialog extends Dialog {

  String imgUrl;
  Function sevaClick;

  final ScreenshotController screenshotController = ScreenshotController();

  MarketingVideoNumberDialog({
    Key? key,
    required this.imgUrl,
    required this.sevaClick,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 34, right: 34),
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                height: 385.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image:
                    AssetImage('assets/images/marketing_video_number_bg.webp'),
                    fit: BoxFit.fill, // 完全填充
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(left: 48, right: 48, top: 120),
                      child: Text(
                        '关注官方视频号',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            decoration: TextDecoration.none,
                            fontSize: 18.sp,
                            color: ColorUtil.color_7D565B,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'jcytFont',),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Screenshot(
                      controller: screenshotController,
                      child: Image.network(
                        imgUrl,
                        width: 160.w,
                        height: 160.w,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(left: 32, right: 32, top: 14),
                      child: Text(
                        '点击下方按钮保存二维码，前往微信扫一扫关注视频号官方账号，即可领取对应奖励',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            decoration: TextDecoration.none,
                            fontSize: 13.sp,
                            color: ColorUtil.color_7D565B,
                            fontFamily: 'jcytFont',
                            height: 1.3),
                      ),
                    )
                  ],
                ),
              ),
              Positioned(
                right: 0,
                top: 60.h,
                child: GestureDetector(
                  child: Container(
                    color: Colors.transparent,
                    padding: const EdgeInsets.only(right: 16, top: 16, left: 16),
                    child: Image.asset(
                      'assets/images/greet_write_diary_close.webp',
                      width: 24.w,
                      height: 24.w,
                    ),
                  ),
                  onTap: () {
                    Get.back();
                  },
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          child: Container(
            width: 252.w,
            height: 54.w,
            margin: const EdgeInsets.only(top: 20),
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/button_bg_yellow.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Text(
              "保存二维码",
              style: TextStyle(
                fontSize: 16.sp,
                color: ColorUtil.color_7C565B,
                fontFamily: FontFamily.jcytFont,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.none,),
            ),
          ),
          onTap: (){
            onPickerClick();
          },
        )
      ],
    );
  }

  /// 获取相册或文件读取权限
  Future<void> onPickerClick() async {
    final context = Get.context;
    if (context == null) {
      return;
    }

    if (Platform.isIOS) {
      final permissionResult =
      await PermissionUtil.invokePermission(Permission.photos);
      if (permissionResult) {
        _save();
        return;
      }

      final permissionResult1 =
      await PermissionUtil.invokePermission(Permission.photosAddOnly);
      if (permissionResult1) {
        _save();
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
          Get.context!, '“Mika”想访问你的相册以用于保存视频号二维码图片', '', '', false, () {}, () {});

      int permissionMilliseconds = 0;
      final isGranted = await PermissionUtil.timeInvokePermission(
        permission,
        onTime: (time) => permissionMilliseconds = time,
      );
      if (isGranted) {
        closePublicPermissionDialog();
        _save();
      } else {
        if (permissionMilliseconds < 500) {
          showPublicPermissionDialog(
              Get.context!, '“Mika”想访问你的相册以用于保存视频号二维码图片', '不允许', '去设置', true, () {
            closePublicPermissionDialog();
          }, () {
            if (Platform.isIOS) {
              SettingManager.openAppSettings();
            }
            if (Platform.isAndroid) {
              openAppSettings();
            }
            closePublicPermissionDialog();
          });
        } else {
          closePublicPermissionDialog();
          MyToastUtil.showFormalToast('获取权限失败辣~');
        }
      }
    }
  }

  /// 保存图片
  _save() {
    screenshotController
        .capture(delay: const Duration(milliseconds: 50))
        .then((capturedImage) async {
          if(null != capturedImage){
            SaveToAlbum.save(capturedImage);
            await Future.delayed(const Duration(milliseconds: 1000));
            sevaClick();
            Get.back();
          }
    }).catchError((onError) {
      MyToastUtil.showFormalToast(onError);
    });
  }
}
