import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mika/app.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/event/drip_event.dart';
import 'package:mika/main.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/utils/text_input_limit.dart';
import 'package:mika/view/drip/drip_detail_state.dart';
import 'package:mika/view/drip/drip_upload_data.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../bean/album_detail_bean.dart';
import '../../bean/album_list_bean.dart';
import '../../core/permission/permission_util.dart';
import '../../core/picker/photo_picker.dart';
import '../../core/utils/my_toast_util.dart';
import '../../net/api.dart';
import '../../route/Routes.dart';

class DripDetailLogic extends GetxController {
  final DripDetailState state = DripDetailState();
  AlbumListItemBean? _albumListItemBean;
  late StreamSubscription<DripEvent> _event;
  int albumCount = 0;
  int photoCount = 0;

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    state.titleName.value = 'Mika日记';
    state.isDelete.value = false;
    state.photoList.value = [];
    state.deleteList.value = [];
    final data = Get.arguments['data'];
    albumCount = Get.arguments['albumCount'] ?? 0;
    photoCount = Get.arguments['photoCount'] ?? 0;
    if (data is AlbumListItemBean) {
      _albumListItemBean = data;
      state.titleName.value = data.name ?? '';
    }
    _requestAlbumDetail();
    _event = App.eventBus.on<DripEvent>().listen((event) {
      if (event.message == 'change_success') {
        _requestAlbumDetail();
      }
    });
  }

  @override
  void onClose() {
    super.onClose();
    _event.cancel();
  }

  void _requestAlbumDetail() {
    if (_albumListItemBean?.id == null) {
      MyToastUtil.showFormalToast('数据异常辣~');
      onBackClick();
      return;
    }
    Api.post((client) {
      return client.requestAlbumDetail(_albumListItemBean!.id!);
    }).then((v) {
      // state.titleName.value = v?.name ?? 'Mika日记';
      _sortAlbumData(v?.pictures);
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
      onBackClick();
    });
  }

  void _sortAlbumData(List<AlbumDetailItemBean>? list) {
    final Map<String, List<AlbumDetailItemBean>> map = {};
    final format1 = DateFormat('yyyy-MM-dd HH:mm:ss');
    final format2 = DateFormat('yyyy-MM-dd');
    list?.forEach((item) {
      var key = format2.format(format1.parse(item.create_time ?? ''));
      if (map.containsKey(key)) {
        map[key]!.add(item);
      } else {
        map[key] = [item];
      }
    });
    final List<AlbumPictureBean> results = [];
    for (var item in map.keys) {
      results.add(AlbumPictureBean(item, map[item] ?? []));
    }
    results.sort(
        (a, b) => DateTime.parse(b.time).compareTo(DateTime.parse(a.time)));
    state.photoList.value = results;
    if (results.isEmpty) {
      state.isDelete.value = false;
    }
  }

  bool isAllSelect(int index) {
    final list = state.photoList[index].photoList;
    var isAll = true;
    for (var item in list) {
      if (!state.deleteList.contains(item.id)) {
        isAll = false;
        break;
      }
    }
    return isAll;
  }

  void onBackClick() {
    Get.back();
  }

  void onDeleteClick() {
    state.deleteList.value = [];
    state.isDelete.value = true;
  }

  void onCancelClick() {
    state.isDelete.value = false;
  }

  void onConfirmClick() {
    if (state.deleteList.isEmpty) {
      return;
    }
    Api.post((client) {
      return client.requestDeleteAlbumItem(state.deleteList);
    }).then((v) {
      _deletePhotoSuccess();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  void _deletePhotoSuccess() {
    MyToastUtil.showFormalToast('删除成功辣~');
    App.eventBus.fire(DripEvent('delete_success'));
    MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_ALBUM);
    _requestAlbumDetail();
    state.deleteList.value = [];
  }

  void onDeleteItemClick(int? id) {
    if (id == null) {
      return;
    }
    List<int> list = [];
    for (var item in state.deleteList) {
      list.add(item);
    }
    if (list.contains(id)) {
      list.remove(id);
    } else {
      list.add(id);
    }
    state.deleteList.value = list;
  }

  void onItemDetailClick(List<AlbumDetailItemBean> data, int index) {
    Get.toNamed(Routes.dripPhoto, arguments: {'list': data, 'index': index});
  }

  void onAllSelectClick(int index) {
    final list = state.photoList[index].photoList;
    final List<int> newList = [];
    for (var item in state.deleteList) {
      newList.add(item);
    }
    for (var item in list) {
      if (!state.deleteList.contains(item.id)) {
        newList.add(item.id ?? 0);
      }
    }
    state.deleteList.value = newList;
  }

  void onAllUnSelectClick(int index) {
    final list = state.photoList[index].photoList;
    final List<int> newList = [];
    for (var item in state.deleteList) {
      newList.add(item);
    }
    for (var item in list) {
      if (state.deleteList.contains(item.id)) {
        newList.remove(item.id);
      }
    }
    state.deleteList.value = newList;
  }

  Future<void> onAddClick() async {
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
          Get.context!, '“Mika”想访问你的相册以用于上传照片', '', '', false, () {}, () {});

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
              Get.context!, '“Mika”想访问你的相册以用于上传照片', '不允许', '去设置', true, () {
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
    if (Get.context == null) {
      return;
    }
    final isVip = globalStoreData.mProperty.value?.isVip() == true;
    final results = await PickerPhotoUtils.pickerPhoto(
        context: Get.context!, count: isVip ? 9 : 1);
    if (results.isEmpty) {
      return;
    }
    final List<DripUploadData> list = [];
    final dateTime = DateTime.now();
    final random = Random();
    for (var item in results) {
      list.add(DripUploadData(
        random.nextInt(10000),
        item.path,
        '',
        item.createTime,
        dateTime,
      ));
    }
    var count = 0;
    for (var item in state.photoList) {
      count += item.photoList.length;
    }
    Get.toNamed(Routes.dripUpload, arguments: {
      'list': list,
      'id': _albumListItemBean?.id,
      'albumCount': albumCount,
      'photoCount': photoCount + count,
    });
  }
}
