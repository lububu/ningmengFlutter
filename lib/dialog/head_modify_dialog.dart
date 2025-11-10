import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:permission_handler/permission_handler.dart';
import '../bean/head_list_bean.dart';
import '../constant/ColorUtil.dart';
import '../core/permission/permission_util.dart';
import '../core/picker/photo_picker.dart';
import '../core/utils/aliyun_oss_util.dart';
import '../net/api.dart';
import '../route/Routes.dart';
import '../user/user_center.dart';
import '../utils/text_input_limit.dart';
import '../utils/utils.dart';
import 'head_save_dialog.dart';

Future<dynamic> showHeadModifyDialog(Function onUpClick) {
  return showDialog(
      context: Get.context!,
      barrierColor: Colors.transparent,
      barrierDismissible: false,
      useRootNavigator: true,
      useSafeArea: false,
      builder: (_) {
        return PopScope(
            canPop: false,
            child: ShowHeadModifyDialog(onUpClick: onUpClick,));
      });
}

/// 修改头像弹窗
class ShowHeadModifyDialog extends StatefulWidget {

  Function onUpClick;

  ShowHeadModifyDialog(
      {Key? key,required this.onUpClick})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _ShowHeadModifyDialogState();
  }
}

class _ShowHeadModifyDialogState extends State<ShowHeadModifyDialog> {
  final UserManager userCenter = Get.find<UserManager>();

  /// 是否修改了头像
  var isUp = false;

  /// 头像列表
  var headList = <Heads>[];
  
  @override
  void initState() {
    super.initState();
    doHttpGetHeadList();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(left: 18, right: 18),
        child: Column(
          children: [
            Container(
              alignment: Alignment.topRight,
              height: 27.h,
              margin: const EdgeInsets.only(top: 16),
            ),
            SizedBox(height: 40.h),
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  width: 355.w,
                  height: 600.h,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/login_bg1_new1.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                          height: 426.h,
                          margin:
                          EdgeInsets.only(top: 150.h, left: 26, right: 26),
                          padding: const EdgeInsets.only(
                              top: 25, bottom: 25, left: 28, right: 24),
                          decoration: BoxDecoration(
                            color: ColorUtil.color_FDF5EC,
                            borderRadius: BorderRadius.circular(40.w),
                          ),
                          child: MediaQuery.removePadding(
                            context: context,
                            removeTop: true,
                            child: ListView.builder(
                              itemCount: headList.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  width: double.infinity,
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: headList[index].name!
                                                .split('')
                                                .map((char) => Text(
                                              char,
                                              style: TextStyle(
                                                  fontSize: 14.sp,
                                                  color: ColorUtil
                                                      .color_7D565B,
                                                  fontWeight:
                                                  FontWeight.w600),
                                            ))
                                                .toList(),
                                          ),
                                          SizedBox(
                                            width: 28.w,
                                          ),
                                          Expanded(
                                            child: Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment
                                                  .spaceBetween,
                                              children: [
                                                GestureDetector(
                                                  child: Container(
                                                    width: 90.w,
                                                    height: 90.w,
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius: BorderRadius.circular(20.w),
                                                      image: DecorationImage(
                                                        image: NetworkImage(headList[index].imgs?[0] ?? ''),
                                                        fit: BoxFit.fill,
                                                      ),
                                                      border: headList[index].selectIndex == 0 ? Border.all(
                                                        color: ColorUtil.color_EDBE4F,
                                                        width: 3.2,
                                                        style: BorderStyle.solid,
                                                      ) : Border.all(
                                                        color: ColorUtil.color_FAE2BA,
                                                        width: 3,
                                                        style: BorderStyle.solid,
                                                      ),
                                                    ),
                                                  ),
                                                  onTap: (){
                                                    selectHead(index,0);
                                                  },
                                                ),
                                                GestureDetector(
                                                  child: Container(
                                                    width: 90.w,
                                                    height: 90.w,
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius: BorderRadius.circular(20.w),
                                                      image: DecorationImage(
                                                        image: NetworkImage(headList[index].imgs?[1] ?? ''),
                                                        fit: BoxFit.fill,
                                                      ),
                                                      border: headList[index].selectIndex == 1 ? Border.all(
                                                        color: ColorUtil.color_EDBE4F,
                                                        width: 3,
                                                        style: BorderStyle.solid,
                                                      ) : Border.all(
                                                        color: ColorUtil.color_FAE2BA,
                                                        width: 3,
                                                        style: BorderStyle.solid,
                                                      ),
                                                    ),
                                                  ),
                                                  onTap: (){
                                                    selectHead(index,1);
                                                  },
                                                )
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      index != 4
                                          ? Image.asset('assets/images/head_modify_hr.webp', fit: BoxFit.fitWidth,)
                                          : const SizedBox(),
                                      index != 4
                                          ? SizedBox(
                                        height: 10.h,
                                      )
                                          : SizedBox(
                                        height: 0.h,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ))
                    ],
                  ),
                ),
                Container(
                  width: 355.w,
                  height: 137.h,
                  padding: EdgeInsets.only(top: 12.h),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                      AssetImage('assets/images/login_bg1_new_stack.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Column(
                    children: [
                      GestureDetector(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(44.w),
                          child: Image.network(
                            userCenter.user?.head ?? '',
                            width: 86.w,
                            height: 86.w,
                            fit: BoxFit.cover,
                            errorBuilder: (ctx, error, ss) {
                              return Image.asset(
                                userCenter.user?.defaultHead() ??
                                    assetPath("default_head_1.webp"),
                                width: 86.w,
                                height: 86.w,
                                fit: BoxFit.cover,
                              );
                            },
                          ),
                        ),
                        onTap: () {
                          selectImg();
                        },
                      )
                    ],
                  ),
                ),
                Positioned(
                  right: 70.w,
                  left: 0,
                  child: GestureDetector(
                    child: Image.asset(
                      'assets/images/head_modify_album.webp',
                      width: 36.w,
                      height: 36.w,
                    ),
                    onTap: () {
                      selectImg();
                    },
                  ),
                )
              ],
            ),
            SizedBox(
              height: 16.h,
            ),
            GestureDetector(
              child: Container(
                width: 80.w,
                alignment: Alignment.center,
                color: Colors.transparent,
                padding: const EdgeInsets.only(bottom: 20),
                child: Image.asset(
                  'assets/images/login_dialog_one_close.webp',
                  width: 35.w,
                  height: 35.w,
                  fit: BoxFit.fill,
                ),
              ),
              onTap: () {
                Get.back();
              },
            )
          ],
        ),
      ),
    );
  }

  /// 获取头像列表
  void doHttpGetHeadList() {
    Api.post((client) {
      return client.listHeads();
    }).then((result) {
      setState(() {
        headList = result?.heads ?? [];
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 选择头像
  void selectHead(int index, int selectIndex) {
    setState(() {
      for (var item in headList) {
        item.selectIndex = -1;
      }
      headList[index].selectIndex = selectIndex;
    });
    showHeadSaveDialog(headList[index].name!, headList[index].imgs![selectIndex], 0, (){
      widget.onUpClick();
      Get.back();
    });
  }

  /// 选择图片获取权限
  Future<void> selectImg() async {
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

      final permissionResult1 = await PermissionUtil.invokePermission(Permission.photosAddOnly);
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
          Get.context!, '“Mika”想访问你的相册以用于上传头像', '', '', false, () {}, () {});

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
              Get.context!, '“Mika”想访问你的相册以用于上传头像', '不允许', '去设置', true, () {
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

      Get.toNamed(Routes.imgCropPage, parameters: {"imgPath": results[0].path})?.then((value) async {
        final imageStr = await ALiYunOssUtil.uploadImage(filePath: value['cropImg']);
        if (imageStr.isEmpty) {
          MyToastUtil.showFormalToast('上传失败辣~');
          return;
        }
        print("照片上传后地址：$imageStr");
        showHeadSaveDialog('确定保存头像吗？', imageStr, 1, (){
          widget.onUpClick();
          Get.back();
        });
      });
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
