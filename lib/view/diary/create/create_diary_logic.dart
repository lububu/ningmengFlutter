import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mika/constant/mood.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/task_utils.dart';
import 'package:mika/utils/text_input_limit.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../app.dart';
import '../../../bean/diary_bean.dart';
import '../../../core/permission/permission_util.dart';
import '../../../core/picker/photo_picker.dart';
import '../../../core/utils/aliyun_oss_util.dart';
import '../../../dialog/public_dialog.dart';
import '../../../event/home_refresh_event.dart';
import '../../../model/create_diary_mood_bean.dart';
import '../../../net/api.dart';
import '../../../user/user_center.dart';
import 'create_diary_state.dart';

class CreateDiaryLogic extends GetxController {
  final CreateDiaryState state = CreateDiaryState();
  UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    state.diaryItemBean.value = (Get.arguments != null) ? (Get.arguments["bean"] ?? null) : null;

    if(null != state.diaryItemBean.value){
      state.titleController.text = state.diaryItemBean.value?.name ?? "";
      state.titleLength.value = state.titleController.text.characters.length;
      state.contentController.text = state.diaryItemBean.value?.content ?? "";
      state.contentLength.value = state.contentController.text.length;
      state.imgUrl.value = state.diaryItemBean.value?.image ?? "";
      state.id = state.diaryItemBean.value?.id ?? 0;
    }else{
      state.titleController.text = (Get.arguments != null) ? (Get.arguments["title"] ?? "") : "";
      state.titleLength.value = state.titleController.text.characters.length;
      state.contentController.text = (Get.arguments != null) ? (Get.arguments["content"] ?? "") : "";
      state.contentLength.value = state.contentController.text.length;
      state.imgUrl.value = (Get.arguments != null) ? (Get.arguments["img"] ?? "") : "";

      final id = (Get.arguments != null) ? (Get.arguments["id"] ?? "0") : "0";
      state.id = int.parse(id);
    }

    state.source.value = (Get.arguments != null) ? (Get.arguments["source"] ?? "") : "";
    state.dateStr.value = (Get.arguments != null) ? (Get.arguments["date"] ?? "") : "";
    final moodIndex = (Get.arguments != null) ? (Get.arguments["moodIndex"] ?? "-1") : "-1";
    state.defaultMoodIndex.value = int.parse(moodIndex);

    // 不等于则说明是编辑
    if (state.id != 0) {
      state.comparisonTitleLength = state.titleLength.value;
      state.comparisonContentLength = state.contentLength.value;
      state.comparisonSelectMoodStr =
      MoodConstant.moodList[state.defaultMoodIndex.value];
      state.comparisonImgUrl = state.imgUrl.value;
    }

    getDateStr();
    initMood();
  }

  /// 初始化心情数据
  void initMood() {
    int i = 0;
    for (var value in MoodConstant.moodList) {
      i += 1;
      state.moods.value.add(CreateDiaryMoodBean(
          imgUrl: "assets/images/home_riji_img$i.png",
          isSelected: false,
          describe: value));
    }

    if (state.defaultMoodIndex.value != -1) {
      onClickMood(state.defaultMoodIndex.value);
    }
  }

  /// 点击心情
  void onClickMood(int index) {
    for (var i = 0; i < state.moods.value.length; i++) {
      state.moods.value[i].isSelected = false;
    }
    state.moods.value[index].isSelected = true;

    _setMoodStr(index);

    state.moods.refresh();
  }

  /// 保存日记
  void sevaDiary() {
    if (state.selectMoodStr.value.isEmpty) {
      state.moodAnimationController.start();
      MyToastUtil.showFormalToast('请选择你今天的心情哦');
    } else {
      Api.post((client) {
        return state.id != 0
            ? client.createDiary(
            state.id,
            state.selectMoodStr.value,
            state.titleController.text,
            state.contentController.text,
            state.imgUrl.value,
            null)
            : client.createDiary(
            null,
            state.selectMoodStr.value,
            state.titleController.text,
            state.contentController.text,
            state.imgUrl.value,
            state.dateStr.value != ''
                ? '${state.dateStr.value} 00:00:02'
                : null);
      }).then((v) {
        MyToastUtil.showFormalToast('已定格今天的美好瞬间');
        if (state.id == 0) {
          var elementList = ["心情"];
          if (state.titleController.text.isNotEmpty) {
            elementList.add("标题");
          }
          if (state.contentController.text.isNotEmpty) {
            elementList.add("内容");
          }
          if (state.imgUrl.value.isNotEmpty) {
            elementList.add("图片");
          }
          ssReportSSEEvent("diary_over", parameters: {
            "role": userCenter.user?.mika?.inviter == true ? "咪" : "龟",
            "mood": state.selectMoodStr.value,
            "element": elementList
          });

          userCenter.updateUserinfo();
          MessageManager.syncStatusMessage(MessageManager.MESSAGE_RED_MESSAGE);
          MessageManager.syncStatusMessage(MessageManager.MESSAGE_DIARY_FRESH);
          App.eventBus.fire(RefreshDiaryEvent(year: int.parse(state.toYearMonth.value.substring(0,4)),month: int.parse(state.toYearMonth.value.substring(5, 7))));

          Future.delayed(const Duration(milliseconds: 400)).then((v) {
            if (state.source.value == "remind") {
              App.eventBus.fire(GreetCloseEvent());
            }
            finishTask("compelte_task");
            finishTask("diary");
            Get.back();
          });
        } else {
          if(null != state.diaryItemBean.value){
            state.diaryItemBean.value?.name = state.titleController.text;
            state.diaryItemBean.value?.content = state.contentController.text;
            state.diaryItemBean.value?.image = state.imgUrl.value;
            state.diaryItemBean.value?.mood = state.selectMoodStr.value;
          }
          MessageManager.syncStatusMessage(MessageManager.MESSAGE_DIARY_FRESH);
          App.eventBus.fire(RefreshDiaryEvent());
          Get.back(result: {"bean": state.diaryItemBean.value});
        }
      }).catchError((e) {
        if (e is RequestFailException) {
          MyToastUtil.showFormalToast(e.msg);
        } else {
          MyToastUtil.showFormalToast('网络请求出错辣~');
        }
      });
    }
  }

  /// 选择图片获取权限
  Future<void> selectImg() async {
    lossFocusNode();
    final context = Get.context;
    if (context == null) {
      return;
    }

    if (Platform.isIOS) {
      final permissionResult =
      await PermissionUtil.invokePermission(Permission.photos);
      if (permissionResult) {
        await _onPickerClick();
        return;
      }

      final permissionResult1 =
      await PermissionUtil.invokePermission(Permission.photosAddOnly);
      if (permissionResult1) {
        await _onPickerClick();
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
          Get.context!, '“Mika”想访问你的相册以用于保存日记', '', '', false, () {}, () {});

      int permissionMilliseconds = 0;
      final isGranted = await PermissionUtil.timeInvokePermission(
        permission,
        onTime: (time) => permissionMilliseconds = time,
      );
      if (isGranted) {
        closePublicPermissionDialog();
        await _onPickerClick();
      } else {
        if (permissionMilliseconds < 500) {
          showPublicPermissionDialog(
              Get.context!, '“Mika”想访问你的相册以用于保存日记', '不允许', '去设置', true, () {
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

  /// 选择照片
  Future<void> _onPickerClick() async {
    if (Get.context == null) {
      return;
    }
    try{
      final results =
      await PickerPhotoUtils.pickerPhoto(context: Get.context!, count: 1);
      if (results.isEmpty) {
        return;
      }
      print("照片本地地址：${results[0].path}");
      final imageStr = await ALiYunOssUtil.uploadImage(filePath: results[0].path);
      if (imageStr.isEmpty) {
        MyToastUtil.showFormalToast('上传失败辣~');
        return;
      }
      state.imgUrl.value = imageStr;
      print("照片上传后地址：${state.imgUrl.value}");
      MyToastUtil.showFormalToast('上传成功噜');
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 403) {
          MyToastUtil.showFormalToast('权限不足，请重试或检查设置');
        } else {
          MyToastUtil.showFormalToast('上传失败: ${e.message}');
        }
      } else {
        MyToastUtil.showFormalToast('上传失败: ${e.toString()}');
      }
    }
  }

  /// 设置心情
  void _setMoodStr(int index) {
    state.selectMoodStr.value = MoodConstant.moodList[index];
  }

  /// 返回
  void back() {
    if (state.id != 0) {
      if (state.comparisonTitleLength != state.titleLength.value ||
          state.comparisonContentLength != state.contentLength.value ||
          state.comparisonSelectMoodStr != state.selectMoodStr.value ||
          state.comparisonImgUrl != state.imgUrl.value) {
        showPublicBirdDialog(Get.context!, '你的日记还未保存，是否保存呢？', '直接退出', '保存并退出',
                () {
              Get.back();
            }, () {
              sevaDiary();
            });
      } else {
        Get.back();
      }
    } else {
      if (state.selectMoodStr.value != '') {
        if (state.isSaveDiary.value == false) {
          showPublicBirdDialog(Get.context!, '你的日记还未保存，是否保存呢？', '直接退出', '保存并退出',
                  () {
                if (state.source.value == "remind") {
                  App.eventBus.fire(GreetCloseEvent());
                }
                Get.back();
              }, () {
                sevaDiary();
              });
        }
      } else {
        if (state.source.value == "remind") {
          App.eventBus.fire(GreetCloseEvent());
        }
        Get.back();
      }
    }
  }

  /// 删除照片
  void deleteImg() {
    lossFocusNode();
    state.imgUrl.value = '';
  }

  /// 得到当前年月日
  void getDateStr() {
    if(state.dateStr.value == ""){
      DateTime now = DateTime.now();
      int year = now.year;
      String month = '${now.month.toString().padLeft(2, '0')}月';
      String day = now.day.toString().padLeft(2, '0');
      state.toDay.value = day;
      state.toYearMonth.value = '$year年$month';
    }else{
      state.toDay.value = state.dateStr.value.substring(8,10);
      state.toYearMonth.value = '${state.dateStr.value.substring(0,4)}年${state.dateStr.value.substring(5,7)}月';
    }
  }

  /// 失去焦点
  void lossFocusNode() {
    state.titleFocusNode.unfocus();
    state.contentFocusNode.unfocus();
  }

  @override
  void onClose() {
    state.titleController.dispose();
    state.contentController.dispose();
    state.moodAnimationController.removeListener();
    super.onClose();
  }
}