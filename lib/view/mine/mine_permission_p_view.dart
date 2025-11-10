import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';
import 'package:mika/view/mine/mine_permission_p_logic.dart';
import 'package:mika/view/mine/mine_permission_p_state.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../constant/ColorUtil.dart';
import '../../dialog/public_dialog.dart';

/// 个人中心 权限设置
class MinePermissionPPage extends StatelessWidget {
  MinePermissionPPage({Key? key}) : super(key: key);

  final MinePermissionPLogic logic = Get.put(MinePermissionPLogic());
  final MinePermissionPState state = Get.find<MinePermissionPLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.topCenter,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/gird_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Stack(
          // alignment: Alignment.center,
          children: [
            ListView(
              children: [
                Container(
                  alignment: Alignment.topCenter,
                  margin: const EdgeInsets.only(top: 40),
                  height: 8.h,
                ),
                Stack(
                  children: [
                    Container(
                      margin:
                          const EdgeInsets.only(left: 18, right: 18, top: 12),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/my_bg1.webp'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        child: Column(
                          children: [
                            Obx(() => GestureDetector(
                              child: Container(
                                padding:
                                const EdgeInsets.only(top: 24, bottom: 24),
                                child: MinePermissionPItemWidget(
                                  titleStr: '访问通知权限',
                                  desStr: '用于应用给用户发送提醒信息通知',
                                  arrowImgPath:
                                  'assets/images/mine_home_item_arrow_right_img.webp',
                                  isAllow:
                                  state.notificationIntStatus.value == 1,
                                ),
                              ),
                              onTap: () async {
                                if (state.notificationIntStatus.value == 3) {
                                  MyToastUtil.showFormalToast(
                                      '请移步到app设置中打开通知权限');
                                  return;
                                }
                                PermissionStatus status =
                                await Permission.notification.request();
                                if (status.isGranted) {
                                  state.notificationIntStatus.value = 1;
                                } else if (status ==
                                    PermissionStatus.permanentlyDenied) {
                                  state.notificationIntStatus.value = 3;
                                } else {
                                  state.notificationIntStatus.value = 2;
                                }
                              },
                            )),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),
                            Obx(() => Container(
                              padding:
                              const EdgeInsets.only(top: 24, bottom: 24),
                              child: GestureDetector(
                                child: MinePermissionPItemWidget(
                                  titleStr: '访问储存权限',
                                  desStr: '用于相册、哔哔、分享储存/写入图片内容',
                                  arrowImgPath:
                                  'assets/images/mine_home_item_arrow_right_img.webp',
                                  isAllow: state.photosIntStatus.value == 1,
                                ),
                                onTap: () async {
                                  if (state.photosIntStatus.value == 3) {
                                    MyToastUtil.showFormalToast(
                                        '请移步到app设置中打开相册权限');
                                    return;
                                  }
                                  PermissionStatus status =
                                  await Permission.photos.request();
                                  if (status.isGranted) {
                                    state.photosIntStatus.value = 1;
                                  } else if (status ==
                                      PermissionStatus.permanentlyDenied) {
                                    state.photosIntStatus.value = 3;
                                  } else {
                                    state.photosIntStatus.value = 2;
                                  }
                                },
                              ),
                            ),),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),
                            Obx(() => Container(
                              padding:
                              const EdgeInsets.only(top: 24, bottom: 24),
                              child: GestureDetector(
                                child: MinePermissionPItemWidget(
                                  titleStr: '读取/写入相册权限',
                                  desStr: '用于哔哔、日记、mika相册、分享图片、更改\n头像场景',
                                  arrowImgPath:
                                  'assets/images/mine_home_item_arrow_right_img.png',
                                  isAllow: state.photosIntStatus.value == 1,
                                ),
                                onTap: () async {
                                  if (state.photosIntStatus.value == 3) {
                                    MyToastUtil.showFormalToast(
                                        '请移步到app设置中打开相册权限');
                                    return;
                                  }
                                  PermissionStatus status =
                                  await Permission.photos.request();
                                  if (status.isGranted) {
                                    state.photosIntStatus.value = 1;
                                  } else if (status ==
                                      PermissionStatus.permanentlyDenied) {
                                    state.photosIntStatus.value = 3;
                                  } else {
                                    state.photosIntStatus.value = 2;
                                  }
                                },
                              ),
                            ),),
                            Image.asset(
                              'assets/images/my_h.png',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),
                            Obx(() => Container(
                              padding:
                              const EdgeInsets.only(top: 24, bottom: 24),
                              child: GestureDetector(
                                child: MinePermissionPItemWidget(
                                  titleStr: '访问相机权限',
                                  desStr: '用于哔哔、你演我猜功能的拍照内容',
                                  arrowImgPath:
                                  'assets/images/mine_home_item_arrow_right_img.webp',
                                  isAllow: state.cameraIntStatus.value == 1,
                                ),
                                onTap: () async {
                                  if (state.cameraIntStatus.value == 3) {
                                    MyToastUtil.showFormalToast(
                                        '请移步到app设置中打开相机权限');
                                    return;
                                  }
                                  PermissionStatus status =
                                  await Permission.camera.request();
                                  if (status.isGranted) {
                                    state.cameraIntStatus.value = 1;
                                  } else if (status ==
                                      PermissionStatus.permanentlyDenied) {
                                    state.cameraIntStatus.value = 3;
                                  } else {
                                    state.cameraIntStatus.value = 2;
                                  }
                                },
                              ),
                            )),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),
                            Obx(() => Container(
                              padding:
                              const EdgeInsets.only(top: 24, bottom: 24),
                              child: GestureDetector(
                                child: MinePermissionPItemWidget(
                                  titleStr: '访问语音权限',
                                  desStr: '用于哔哔、你演我猜功能的麦克风语音内容',
                                  arrowImgPath:
                                  'assets/images/mine_home_item_arrow_right_img.webp',
                                  isAllow: state.microphoneIntStatus.value == 1,
                                ),
                                onTap: () async {
                                  if (state.microphoneIntStatus.value == 3) {
                                    MyToastUtil.showFormalToast(
                                        '请移步到app设置中打开相机权限');
                                    return;
                                  }
                                  PermissionStatus status =
                                  await Permission.microphone.request();
                                  if (status.isGranted) {
                                    state.microphoneIntStatus.value = 1;
                                  } else if (status ==
                                      PermissionStatus.permanentlyDenied) {
                                    state.microphoneIntStatus.value = 3;
                                  } else {
                                    state.microphoneIntStatus.value = 2;
                                  }
                                },
                              ),
                            )),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 12,
                      child: Image.asset(
                        'assets/images/pz.webp',
                        fit: BoxFit.fill,
                        width: 41.w,
                        height: 36.w,
                      ),
                    )
                  ],
                ),
              ],
            ),
            MyAppBar(
              context,
              false,
              title: '权限设置',
              rightType: 2,
              paddingTop: MediaQuery.of(context).padding.top,
            ),
          ],
        ),
      ),
    );
  }
}

class MinePermissionPItemWidget extends StatelessWidget {
  // 构造函数接受传入的参数
  final String titleStr;
  final String desStr;
  final String arrowImgPath;
  final bool isAllow;

  // 构造函数
  MinePermissionPItemWidget({
    Key? key,
    required this.titleStr,
    required this.desStr,
    required this.arrowImgPath,
    required this.isAllow,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Stack(
        children: [
          Row(
            spacing: 5.w,
            children: [
              // 使用传入的 titleStr 显示标题
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    titleStr,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: ColorUtil.color_845D5B,
                    ),
                  ),
                  Text(
                    desStr,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: ColorUtil.color_845D5B,
                    ),
                  ),
                ],
              ),

              Expanded(child: Container()), // 占位

              Text(
                isAllow ? '已允许' : '未允许',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xff675A52),
                ),
              ),

              // 使用传入的 arrowImgPath 来加载箭头图片
              Image.asset(
                arrowImgPath,
                width: 16.w,
                height: 16.h,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
