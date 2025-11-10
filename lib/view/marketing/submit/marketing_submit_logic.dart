import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../bean/amway_list_bean.dart';
import '../../../constant/ColorUtil.dart';
import '../../../core/permission/permission_util.dart';
import '../../../core/picker/photo_picker.dart';
import '../../../core/utils/aliyun_oss_util.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../dialog/marketing_audit_failed_dialog.dart';
import '../../../dialog/public_dialog.dart';
import '../../../net/api.dart';
import '../../../utils/Analytics.dart';
import '../../../utils/text_input_limit.dart';
import 'marketing_submit_state.dart';

class MarketingSubmitLogic extends GetxController {
  final MarketingSubmitState state = MarketingSubmitState();

  @override
  void onInit() {
    super.onInit();
    state.isShowFailed.value = Get.parameters['isShowFailed'] ?? '';
    state.item.value = Get.arguments['amwayItem'] as AmwayItem;
    state.taskItem.value = Get.arguments['task'] as AmwayItemTask;

    ssReportSSEEvent("fission_im", parameters: {"platform": state.item.value!.platform!, "name":"详情页"});

    if(state.isShowFailed.value == 'true'){
      Future.delayed(const Duration(milliseconds: 300), () {
        Get.dialog(
            PopScope(
                child: MarketingAuditFailedDialog(faileStr: state.taskItem.value!.reason!)),
            useSafeArea: false,
            barrierDismissible: false,
            barrierColor: ColorUtil.color_dialog_bg,
            transitionDuration: const Duration(milliseconds: 300)).then((value){
        });
      });
    }
  }

  /// 提交
  void doHttpSubmit() {
    if(canSubmit()){
      Api.post((client) {
        return client.submitReview(
            state.item.value!.platform!,
            state.ordinaryUrl.value,
            state.selectImgUrl.value,
            state.item.value!.platform == '视频号' ? state.worksImgUrl.value : null,
            state.taskItem.value!.id!);
      }).then((result) {
        MyToastUtil.showFormalToast('提交成功辣~快马加鞭审核ing');
        Get.back(result: {'str': "success"});
      }).catchError((e) {
        if (e is RequestFailException) {
          MyToastUtil.showFormalToast(e.msg);
        } else {
          MyToastUtil.showFormalToast('网络请求出错辣~');
        }
      });
    }else{
      if(state.item.value!.platform == '视频号'){
        if(state.worksImgUrl.value == '点击上传作品截图' || state.selectImgUrl.value == '点击上传主页截图'){
          MyToastUtil.showFormalToast('请提交内容呦');
        }else{
          state.animationController.start();
        }
      }else if(state.item.value!.platform == 'QQ频道'){
        if(state.ordinaryUrl.value == ''){
          MyToastUtil.showFormalToast('请提交内容呦');
        }else{
          state.animationController.start();
        }
      }else{
        if(state.ordinaryUrl.value == '' || state.selectImgUrl.value == '点击上传主页截图'){
          MyToastUtil.showFormalToast('请提交内容呦');
        }else{
          state.animationController.start();
        }
      }
    }
  }

  /// 清除提交信息
  /// url：清除作品链接
  /// img：清除主页截图
  void clearSubmitInfo(String str) {
    if(str == state.worksImgStr){
      state.worksImgUrl.value = '点击上传作品截图';
    }else if (str == state.imgStr) {
      state.selectImgUrl.value = '点击上传主页截图';
    } else {
      state.inputUrl.value = '';
      state.ordinaryUrl.value = '';
      state.inputController.text = '';
    }
  }

  /// 判断提交按钮是否可以点击
  bool canSubmit() {
    bool isSubmit = false;
    if(state.item.value!.platform == '视频号'){
      isSubmit = state.worksImgUrl.value != '点击上传作品截图' &&
          state.selectImgUrl.value != '点击上传主页截图' &&
          state.isKnow.value == true;
    }else if(state.item.value!.platform == 'QQ频道'){
      isSubmit = state.ordinaryUrl.value != '' &&
          state.isKnow.value == true;
    }else{
      isSubmit = state.ordinaryUrl.value != '' &&
          state.selectImgUrl.value != '点击上传主页截图' &&
          state.isKnow.value == true;
    }
    return isSubmit;
  }

  /// 选择图片获取权限
  Future<void> selectImg(String str) async {
    final context = Get.context;
    if (context == null) {
      return;
    }

    if (Platform.isIOS) {
      final permissionResult =
          await PermissionUtil.invokePermission(Permission.photos);
      if (permissionResult) {
        await _onPickerClick(str);
        return;
      }
      final permissionResult1 =
      await PermissionUtil.invokePermission(Permission.photosAddOnly);
      if (permissionResult1) {
        await _onPickerClick(str);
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
          Get.context!, '“Mika”想访问你的相册以用于上传截图', '', '', false, () {}, () {});

      int permissionMilliseconds = 0;
      final isGranted = await PermissionUtil.timeInvokePermission(
        permission,
        onTime: (time) => permissionMilliseconds = time,
      );
      if (isGranted) {
        closePublicPermissionDialog();
        await _onPickerClick(str);
      } else {
        if (permissionMilliseconds < 500) {
          showPublicPermissionDialog(
              Get.context!, '“Mika”想访问你的相册以用于上传截图', '不允许', '去设置', true, () {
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
  Future<void> _onPickerClick(String str) async {
    if (Get.context == null) {
      return;
    }
    try {
      final results =
          await PickerPhotoUtils.pickerPhoto(context: Get.context!, count: 1);
      if (results.isEmpty) {
        return;
      }
      print("照片本地地址：${results[0].path}");
      final imageStr =
          await ALiYunOssUtil.uploadImage(filePath: results[0].path);
      if (imageStr.isEmpty) {
        MyToastUtil.showFormalToast('上传失败辣~');
        return;
      }
      if(str == state.worksImgStr){
        state.worksImgUrl.value = imageStr;
      }else if (str == state.imgStr) {
        state.selectImgUrl.value = imageStr;
      }
      print("照片上传后地址：$imageStr");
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
}
