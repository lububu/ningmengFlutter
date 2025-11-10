import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/aliyun_oss_util.dart';
import 'package:mika/net/api.dart';
import 'package:mika/utils/text_input_limit.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

import '../../app.dart';
import '../../bean/album_list_bean.dart';
import '../../core/permission/permission_util.dart';
import '../../core/picker/photo_picker.dart';
import '../../core/utils/my_toast_util.dart';
import '../../dialog/public_dialog.dart';
import '../../event/drip_event.dart';
import '../../message/message_manager.dart';
import '../../utils/Analytics.dart';
import 'drip_create_state.dart';

class DripCreateLogic extends GetxController {
  final DripCreateState state = DripCreateState();
  final TextEditingController controller = TextEditingController();
  final FocusNode focusNode = FocusNode();
  final ShakeAnimationController shakeController = ShakeAnimationController();
  int? albumId;
  int albumCount = 0;
  final List<String> coverList = [
    'assets/images/drip_create_cover_img1.png',
    'assets/images/drip_create_cover_img2.png',
    'assets/images/drip_create_cover_img3.png',
    'assets/images/drip_create_cover_img4.png',
    'assets/images/drip_create_cover_img5.png',
    'assets/images/drip_create_cover_img6.png',
  ];
  final List<String> selectList = [
    'assets/images/drip_create_cover_img1.png',
    'assets/images/drip_create_cover_img2.png',
    'assets/images/drip_create_cover_img3.png',
    'assets/images/drip_create_cover_img4.png',
    'assets/images/drip_create_cover_img5.png',
    'assets/images/drip_create_cover_img6.png',
    // 'assets/images/drip_cover_img1.png',
    // 'assets/images/drip_cover_img2.png',
    // 'assets/images/drip_cover_img3.png',
    // 'assets/images/drip_cover_img4.png',
    // 'assets/images/drip_cover_img5.png',
    // 'assets/images/drip_cover_img6.png',
  ];
  final List<String> uploadList = [
    'http://d.lmfasting.cn/yunshou/3a1958f65eeffc160177aec04494343b.png',
    'http://d.lmfasting.cn/yunshou/3a1958fe9bec246797928df459f22a33.png',
    'http://d.lmfasting.cn/yunshou/3a1958feeacc2213066a6338ec63f6ce.png',
    'http://d.lmfasting.cn/yunshou/3a1958ff269ff81a0d8bd85a6140fa50.png',
    'http://d.lmfasting.cn/yunshou/3a1958ff59b9804ec185f7370993524f.png',
    'http://d.lmfasting.cn/yunshou/3a1958ff878f4ef97aace63459610aba.png',
  ];

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    state.screenWidth.value = MediaQuery.of(Get.context!).size.width;
    state.screenHeight.value = MediaQuery.of(Get.context!).size.height;
    var albumName = 'Mika相册';
    var selectIndex = 1;
    var coverIndex = 1;
    var photoPath = '';
    var photoCount = 0;
    var newCoverPath = "";
    if (Get.arguments != null) {
      final data = Get.arguments['data'];
      albumCount = Get.arguments['albumCount'] ?? 0;
      if (data is AlbumListItemBean) {
        state.isEditPage.value = true;
        albumId = data.id;
        albumName = data.name ?? 'Mika相册';
        selectIndex = (data.cover_type ?? 1) - 1;
        if (selectIndex != 0) {
          coverIndex = uploadList.indexOf(data.cover ?? '') + 1;
          photoPath = coverIndex == 0 ? data.cover ?? '' : '';
        }
        photoCount = data.count ?? 0;
        _requestAlbumCover();
      }
    }
    state.albumName.value = albumName;
    controller.text = albumName;
    state.selectIndex.value = selectIndex;
    state.coverIndex.value = coverIndex;
    state.photoPath.value = photoPath;
    state.photoCount.value = photoCount;
    state.newCoverPath.value = newCoverPath;
    state.imgList.value = [state.photoPath.value, ...selectList];
  }

  @override
  void onClose() {
    super.onClose();
    controller.dispose();
    focusNode.dispose();
    shakeController.removeListener();
  }

  void onBackClick() {
    Get.back();
  }

  void _requestAlbumCover() {
    if (albumId == null) {
      return;
    }
    Api.post((client) {
      return client.requestAlbumCover(albumId!);
    }).then((v) {
      state.newCoverPath.value = v?.image ?? '';
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  void onItemClick(int index) {
    final context = Get.context;
    state.isEdit.value = true;
    if (context == null) {
      return;
    }
    if (state.coverIndex.value == 0 && index == 0) {
      _selectImgFromAlbum(context);
      return;
    }
    if (index == 0 && state.photoPath.value.isEmpty) {
      _selectImgFromAlbum(context);
      return;
    }
    if (state.coverIndex.value == index) {
      return;
    }
    state.coverIndex.value = index;
    state.imgList.value = [state.photoPath.value, ...selectList];
  }

  Future<void> _selectImgFromAlbum(BuildContext context) async {
    final context = Get.context;
    if (context == null) {
      return;
    }

    if (Platform.isIOS) {
      final permissionResult =
          await PermissionUtil.invokePermission(Permission.photos);
      if (permissionResult) {
        _onPickerClick();
        return;
      }

      final permissionResult1 =
          await PermissionUtil.invokePermission(Permission.photosAddOnly);
      if (permissionResult1) {
        _onPickerClick();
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
          Get.context!, '“Mika”想访问你的相册以用于更换相册封面', '', '', false, () {}, () {});

      int permissionMilliseconds = 0;
      final isGranted = await PermissionUtil.timeInvokePermission(
        permission,
        onTime: (time) => permissionMilliseconds = time,
      );
      if (isGranted) {
        closePublicPermissionDialog();
        _onPickerClick();
      } else {
        if (permissionMilliseconds < 500) {
          showPublicPermissionDialog(
              Get.context!, '“Mika”想访问你的相册以用于更换相册封面', '不允许', '去设置', true, () {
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

  Future<void> _onPickerClick() async {
    final context = Get.context;
    if (context == null) {
      return;
    }
    final result = await PickerPhotoUtils.pickerPhoto(context: context);
    if (result.isEmpty) {
      return;
    }
    state.photoPath.value = result[0].path;
    state.coverIndex.value = 0;
    state.imgList.value = [state.photoPath.value, ...selectList];
  }

  bool isLoading = false;

  _showLogin() {
    if (isLoading) {
      return;
    }
    isLoading = true;
    Get.dialog(PublicNetWorkProgressDialog(),
            barrierDismissible: false, name: 'LoadingDialog')
        .then((_) {
      isLoading = false;
    });
  }

  _hidLoading() {
    if (isLoading) {
      Get.back();
    }
  }

  Future<void> onSaveClick() async {
    if (isLoading) {
      return;
    }
    _showLogin();
    var cover = '';
    if (state.selectIndex.value == 1 &&
        state.coverIndex.value == 0 &&
        state.photoPath.value.isNotEmpty) {
      cover = await ALiYunOssUtil.uploadImage(filePath: state.photoPath.value);
    } else if (state.selectIndex.value == 1 && state.coverIndex.value > 0) {
      cover = uploadList[state.coverIndex.value - 1];
    } else {
      cover = uploadList[0];
    }
    try {
      final checkResult =
          await Api.postWithBase((client) => client.checkImg(cover));
      if (checkResult?.code != 200) {
        MyToastUtil.showFormalToast(checkResult?.msg ?? "图片包含违规内容");
        _hidLoading();
        return;
      }
    } catch (e) {
      print(e);
      MyToastUtil.showFormalToast("图片内容检测失败");
      _hidLoading();
      return;
    }
    Api.post((client) {
      return client.requestSaveAlbum(
        albumId,
        state.albumName.value,
        cover,
        state.selectIndex.value + 1,
      );
    }).then((v) {
      _hidLoading();
      MyToastUtil.showFormalToast('保存成功辣~');
      App.eventBus.fire(DripEvent('create_success'));
      if (!state.isEditPage.value) {
        //新建相册
        albumCount++;
        ssReportSSEEvent('album_new_suc',
            parameters: {"album_number": albumCount});
      }
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_ALBUM);
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_RED_MESSAGE);
      onBackClick();
    }).catchError((e) {
      _hidLoading();
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  bool isNetImage() {
    return state.photoPath.contains('d.lmfasting.cn');
  }

  void onInputChange(String input) {
    //阶段前面10位
    if (input.characters.length > 10) {
      input = input.substring(0, 10);
    }
    state.albumName.value = input;
  }
}
