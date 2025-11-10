import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_image_gallery_saver/flutter_image_gallery_saver.dart';
import 'package:get/get.dart';
import 'package:mika/app.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../core/permission/permission_util.dart';
import '../../core/utils/my_toast_util.dart';
import '../../dialog/public_dialog.dart';
import '../../user/user_center.dart';
import '../../utils/save_to_album.dart';
import '../../utils/text_input_limit.dart';
import '../common/photo_data.dart';
import '../contact/data/chat_items/message_type.dart';
import 'state.dart';

class NewImageDetailLogic extends GetxController {
  final NewImageDetailState state = NewImageDetailState();

  late final ExtendedPageController pageController;
  var targetCode = "";
  var requestTime = 0;
  var noHistory = false;
  var _isLoading = false;
  var close = false;
  var isEmoji = false;

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    state.curIndex.value = Get.arguments['index'] ?? 0;
    final data = Get.arguments['data'];
    requestTime = Get.arguments['requestTime'] ?? 0;
    isEmoji = Get.arguments['emoji'] != null;
    state.photoList.addAll(data);
    pageController = ExtendedPageController(
      viewportFraction: 1,
      initialPage: state.curIndex.value,
    );
    final userCenter = Get.find<UserManager>();
    targetCode = userCenter.user?.other_user?.code ?? "";
    if (requestTime > 0) {
      showImageDetail();
    }
  }

  @override
  void onClose() {
    super.onClose();
    close = true;
  }

  onPageChanged(int index) {
    state.curIndex.value = index;
  }

  ///直接获取出所有的图片
  showImageDetail() {
    if (_isLoading || noHistory || close) {
      return;
    }
    IRCIMIWGetMessagesCallback callback =
        IRCIMIWGetMessagesCallback(onSuccess: (List<RCIMIWMessage>? t) async {
      print('获取历史消息：${t?.length}');
      final size = (t != null) ? t.length : 0;
      if (size < 20) {
        noHistory = true;
      }
      if (t?.isNotEmpty == true) {
        requestTime = t!.last.sentTime!;
        addMessage(t);
      }
      _isLoading = false;
      showImageDetail();
    }, onError: (int? code) {
      _isLoading = false;
    });
    App.engine
        ?.getMessages(
            RCIMIWConversationType.private,
            targetCode,
            null,
            requestTime,
            RCIMIWTimeOrder.before,
            RCIMIWMessageOperationPolicy.local,
            20,
            callback: callback)
        .then((v) {
      print('获取历史消息1：${v}');
    });
  }

  addMessage(List<RCIMIWMessage> messages) {
    for (var item in messages) {
      if (item.messageType == RCIMIWMessageType.image) {
        final imgMsg = item as RCIMIWImageMessage;
        if (imgMsg.remote?.isNotEmpty == true) {
          state.photoList.add(PhotoData(url: imgMsg.remote));
          continue;
        }
        if (imgMsg.local?.isNotEmpty == true) {
          state.photoList.add(PhotoData(path: imgMsg.local));
          continue;
        }
      } else if (item.messageType == RCIMIWMessageType.custom &&
          (item as RCIMIWCustomMessage).identifier == EMOJI_MESSAGE) {
        ///表情包
        state.photoList.add(PhotoData(url: (item).fields?["emoji"]));
      }
    }
  }

  saveImage(BuildContext context, PhotoData data) async {
    if (data.imgData != null) {
      SaveToAlbum.onSaveScreenshot(context, data.imgData!);
      MyToastUtil.showFormalToast("保存成功");
      return;
    }
    if (data.path?.isNotEmpty == true) {
      final pa = data.path!.replaceFirst("file://", "");
      saveImageToAlbum(data.path!);
      return;
    }
    if (data.url?.isNotEmpty == true) {
      //if (isEmoji) {
        ssReportSSEEvent("bibi_emoji_down_ck",
            parameters: {"emoji_name": data.url!});
      //}
      final file = await DefaultCacheManager().getSingleFile(data.url!);
      if (!await file.exists()) {
        MyToastUtil.showFormalToast("下载图片失败拉");
        return;
      }
      saveImageToAlbum(file.path);
      return;
    }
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
}
