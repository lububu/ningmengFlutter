import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mika/app.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/core/utils/aliyun_oss_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/information_date_bottom.dart';
import 'package:mika/event/drip_event.dart';
import 'package:mika/main.dart';
import 'package:mika/view/drip/drip_main_logic.dart';

import '../../bean/album_detail_bean.dart';
import '../../core/widget/datetime_picker/date_model.dart';
import '../../dialog/drip_note_dialog.dart';
import '../../dialog/drip_time_dialog.dart';
import '../../dialog/public_dialog.dart';
import '../../message/message_manager.dart';
import '../../net/api.dart';
import '../../utils/Analytics.dart';
import 'drip_upload_data.dart';
import 'drip_upload_state.dart';

class DripUploadLogic extends GetxController {
  final DripUploadState state = DripUploadState();
  int albumId = 0;
  int albumCount = 0;
  int photoCount = 0;

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    state.changeToToday.value = false;
    state.photoList.value = Get.arguments['list'];
    albumId = Get.arguments['id'];
    albumCount = Get.arguments['albumCount'] ?? 0;
    photoCount = Get.arguments['photoCount'] ?? 0;
  }

  void onBackClick() {
    Get.back();
  }

  void onDateTimeClick(int index) {
    final List<DripUploadData> list = [];
    for (var item in state.photoList) {
      list.add(item);
    }
    final model = DatePickerModel(currentTime: list[index].createTime);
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
            state.photoList[index].createTime = dateTime;
            state.photoList.value = list;
          },
        ),
      ),
    );
  }

  void onNoteClick(int index) {
    final List<DripUploadData> list = [];
    for (var item in state.photoList) {
      list.add(item);
    }
    Get.bottomSheet(
      enableDrag: false,
      PopScope(
        canPop: true,
        child: DripNoteDialog(
          defaultTex: state.photoList[index].note,
          onResult: (note) {
            state.photoList[index].note = note;
            state.photoList.value = list;
          },
        ),
      ),
    );
  }

  bool isLoading = false;

  onUploadClick() async {
    if (albumId == 0) {
      MyToastUtil.showFormalToast("相册数据异常辣~");
      return;
    }
    final isVip = globalStoreData.mProperty.value?.isVip() == true;
    final currentCount = Get.find<DripMainLogic>().state.totalCount;
    if (isVip && currentCount >= 10000) {
      MyToastUtil.showFormalToast("相册容量已满哦");
      return;
    }
    if (!isVip && currentCount >= 2000) {
      MyToastUtil.showFormalToast("相册容量已满，月卡容量翻5倍哦");
      return;
    }
    if (isLoading) {
      return;
    }
    isLoading = true;
    Get.dialog(
            WillPopScope(
                child: PublicNetWorkProgressDialog(),
                onWillPop: () async => false),
            barrierDismissible: false,
            name: 'LoadingDialog')
        .then((_) {
      isLoading = false;
    });
    List<String> list = [];
    for (var item in state.photoList) {
      list.add(item.path);
    }
    final results = await ALiYunOssUtil.uploadImages(fileList: list);
    if (results.length != list.length) {
      MyToastUtil.showFormalToast("照片上传失败辣~");
      return;
    }

    final format = DateFormat('yyyy-MM-dd HH:mm:ss');
    final List<AlbumUploadItemBean> items = [];
    for (var i = 0; i < results.length; i++) {
      try {
        final checkResult =
            await Api.postWithBase((client) => client.checkImg(results[i]));
        if (checkResult?.code != 200) {
          MyToastUtil.showFormalToast(checkResult?.msg ?? "图片包含违规内容");
          return;
        }
      } catch (e) {
        print(e);
        MyToastUtil.showFormalToast("图片内容检测失败");
        return;
      }

      items.add(AlbumUploadItemBean(
        note: state.photoList[i].note,
        image: results[i],
        time: format.format(state.changeToToday.value
            ? DateTime.now()
            : state.photoList[i].createTime),
      ));
    }
    Api.post((client) {
      return client.requestAddAlbumItem(albumId, items);
    }).then((v) {
      if (isLoading) {
        Get.back();
      }
      MyToastUtil.showFormalToast('保存成功');
      photoCount += items.length;
      ssReportSSEEvent('album_new_photo_suc', parameters: {
        "album_number": albumCount,
        "photo_new_number": items.length,
        'photo_number': photoCount
      });
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_RED_MESSAGE);
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_ALBUM);
      App.eventBus.fire(DripEvent('change_success'));
      Future.delayed(const Duration(milliseconds: 200), () => Get.back());
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
      onBackClick();
    });
  }

  void onCheckClick() {
    state.changeToToday.value = !state.changeToToday.value;
  }
}
