import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mika/dialog/information_date_bottom.dart';
import 'package:mika/net/api.dart';
import 'package:mika/utils/text_input_limit.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

import '../../app.dart';
import '../../bean/album_detail_bean.dart';
import '../../core/permission/permission_util.dart';
import '../../core/utils/my_toast_util.dart';
import '../../core/widget/datetime_picker/date_model.dart';
import '../../dialog/drip_note_dialog.dart';
import '../../dialog/drip_photo_edit_dialog.dart';
import '../../dialog/drip_time_dialog.dart';
import '../../dialog/public_dialog.dart';
import '../../event/drip_event.dart';
import '../../message/message_manager.dart';
import 'drip_photo_state.dart';

class DripPhotoLogic extends GetxController {
  final DripPhotoState state = DripPhotoState();
  late final ExtendedPageController pageController;

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    state.curIndex.value = Get.arguments['index'];
    state.photoList.value = Get.arguments['list'];
    pageController = ExtendedPageController(
      viewportFraction: 1,
      initialPage: state.curIndex.value,
    );
  }

  @override
  void onClose() {
    super.onClose();
    pageController.dispose();
  }

  void onBackClick() {
    Get.back();
  }

  void onEditClick() {
    Get.bottomSheet(
      enableDrag: false,
      PopScope(
        canPop: true,
        child: DripPhotoEditDialog(
          onResult: (result) {
            if (result == 0) {
              //删除
              _onDeleteClick();
            } else if (result == 1) {
              //编辑时间
              _onDateTimeClick();
            } else if (result == 2) {
              //编辑随笔
              _onNoteClick();
            } else if (result == 3) {
              //下载图片
              _onDownClick();
            }
          },
        ),
      ),
    );
  }

  void _onDeleteClick() {
    final context = Get.context;
    if (context == null) {
      return;
    }
    showPublicDizzyDialog(context, '删除的照片将无法恢复哦，确认删除吗？', '取消', '确认删除', () {},
        () {
      Get.back();
      _deletePhoto();
    });
  }

  void _onDateTimeClick() {
    final index = state.curIndex.value;
    final format = DateFormat('yyyy-MM-dd HH:mm:ss');
    final model = DatePickerModel(
        currentTime: format.parse(state.photoList[index].create_time ?? ''));
    const theme = CustomDatePickerTheme();

    final year = model.currentTime.year;
    final month = model.currentTime.month;
    final day = model.currentTime.day;

    Get.bottomSheet(
      enableDrag: false,
      PopScope(
        canPop: false,
        child: InformationDateBottom(
          defaultSelectYear: '$year',
          defaultSelectMonth: month < 10 ? '0$month' : '$month',
          defaultSelectDay: day < 10 ? '0$day' : '$day',
          onCancel: () {},
          onConfirm: (value) {
            //字符串传时间对象
            DateTime dateTime = DateTime.parse(value);
            _updateDateTime(index, dateTime);
          },
        ),
      ),
    );
  }

  void _updateDateTime(int index, DateTime time) {
    final id = state.photoList[index].id ?? 0;
    if (id == 0) {
      return;
    }
    final createTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(time);
    Api.post((client) {
      return client.requestUpdateAlbumItem(id, null, createTime);
    }).then((v) {
      _updateDateTimeSuccess(index, createTime);
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_RED_MESSAGE);
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  void _updateDateTimeSuccess(int index, String time) {
    MyToastUtil.showFormalToast('编辑成功辣~');
    App.eventBus.fire(DripEvent('change_success'));
    MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_ALBUM);
    final List<AlbumDetailItemBean> list = [];
    for (var item in state.photoList) {
      list.add(item);
    }
    list[index].create_time = time;
    state.photoList.value = list;
  }

  void _onNoteClick() {
    final index = state.curIndex.value;
    Get.bottomSheet(
      enableDrag: false,
      PopScope(
        canPop: true,
        child: DripNoteDialog(
          defaultTex: state.photoList[index].note ?? '',
          onResult: (note) {
            _updateNote(index, note);
          },
        ),
      ),
    );
  }

  void _updateNote(int index, String note) {
    final id = state.photoList[index].id ?? 0;
    if (id == 0) {
      return;
    }
    Api.post((client) {
      return client.requestUpdateAlbumItem(id, note, null);
    }).then((v) {
      _updateNoteSuccess(index, note);
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_RED_MESSAGE);
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  void _updateNoteSuccess(int index, String note) {
    MyToastUtil.showFormalToast('编辑成功辣~');
    App.eventBus.fire(DripEvent('change_success'));
    MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_ALBUM);
    final List<AlbumDetailItemBean> list = [];
    for (var item in state.photoList) {
      list.add(item);
    }
    list[index].note = note;
    state.photoList.value = list;
  }

  Future<void> _onDownClick() async {
    final context = Get.context;
    if (context == null) {
      return;
    }

    if (Platform.isIOS) {
      final permissionResult =
      await PermissionUtil.invokePermission(Permission.photos);
      if (permissionResult) {
        _startDownImage();
        return;
      }
      final permissionResult1 =
      await PermissionUtil.invokePermission(Permission.photosAddOnly);
      if (permissionResult1) {
        _startDownImage();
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
          Get.context!, '“Mika”想访问你的相册以用于下载图片保存', '', '', false, () {}, () {});

      int permissionMilliseconds = 0;
      final isGranted = await PermissionUtil.timeInvokePermission(
        permission,
        onTime: (time) => permissionMilliseconds = time,
      );
      if(isGranted){
        closePublicPermissionDialog();
        _startDownImage();
      }else {
        if (permissionMilliseconds < 500) {
          showPublicPermissionDialog(
              Get.context!, '“Mika”想访问你的相册以用于下载图片保存', '不允许', '去设置', true, () {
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

  Future<void> _startDownImage() async {
    try {
      final dio = Dio();
      final url = state.photoList.value[state.curIndex.value].image ?? '';
      final response = await dio.get(url,
          options: Options(responseType: ResponseType.bytes));
      PhotoManager.editor.saveImage(response.data, filename: "mika");
      MyToastUtil.showFormalToast('下载成功辣~');
    } catch (e) {
      // 错误处理
      MyToastUtil.showFormalToast('下载失败辣~');
    }
  }

  void _deletePhoto() {
    final List<int> ids = [];
    ids.add(state.photoList[state.curIndex.value].id ?? 0);
    Api.post((client) {
      return client.requestDeleteAlbumItem(ids);
    }).then((v) {
      _deletePhotoSuccess();
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_RED_MESSAGE);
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
    App.eventBus.fire(DripEvent('change_success'));
    MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_ALBUM);
    List<AlbumDetailItemBean> list = [];
    for (var item in state.photoList) {
      list.add(item);
    }
    final isLast = state.curIndex.value == list.length - 1;
    list.removeAt(state.curIndex.value);
    if (list.isEmpty) {
      Get.back();
      return;
    }
    state.photoList.value = list;
    if (isLast) {
      state.curIndex.value -= 1;
    }
  }
}
