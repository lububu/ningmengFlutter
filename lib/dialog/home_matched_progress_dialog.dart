import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/dialog/dialog_route.dart';
import 'package:mika/bean/other_info.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/view/utils/global_utils.dart';

import '../app.dart';
import '../constant/ColorUtil.dart';
import '../core/utils/my_toast_util.dart';
import '../event/home_refresh_event.dart';
import '../route/Routes.dart';
import '../utils/Analytics.dart';
import '../utils/utils.dart';
import 'home_matched_again_dialog.dart';

/// 首次匹配中弹窗
class HomeMatchedProgressDialog extends StatefulWidget {
  OtherInfo otherInfo;

  HomeMatchedProgressDialog({required this.otherInfo, super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeMatchedProgressDialog(otherInfo: otherInfo);
  }
}

class _HomeMatchedProgressDialog extends State<HomeMatchedProgressDialog>
    with TickerProviderStateMixin {
  _HomeMatchedProgressDialog({required this.otherInfo});

  OtherInfo otherInfo;

  /// 按钮文字
  var btnStr = '确认匹配';
  final userCenter = Get.find<UserManager>();
  late StreamSubscription<UserBean?> listener;

  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    ssReportSSEEvent("home0_mate_page_im", parameters: {"type": "匹配中弹窗"});
    super.initState();
    listener = userCenter.rxUser.listen(_onUserChange);
    // 初始化三个动画控制器
    _controllers = List.generate(
        3,
        (index) => AnimationController(
              vsync: this,
              duration: const Duration(milliseconds: 1000),
            ));

    // 创建动画曲线
    _animations = _controllers
        .map((controller) => CurvedAnimation(
              parent: controller,
              curve: Curves.easeInOut,
            ))
        .toList();

    // 启动动画（延迟启动）
    _controllers[0].repeat(reverse: true);
    Future.delayed(const Duration(milliseconds: 200),
        () => _controllers[1].repeat(reverse: true));
    Future.delayed(const Duration(milliseconds: 400),
        () => _controllers[2].repeat(reverse: true));
  }

  @override
  void dispose() {
    listener.cancel();
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  _onUserChange(UserBean? user) {
    if (user?.other_user != null) {
      // Get.back();
    }
  }

  var inRequest = false;

  _bindMika() {
    if (fastClick()) {
      return;
    }
    ///可以恢复
    if (otherInfo.histories?.isNotEmpty == true) {
      Get.back();
      showDialog(
          context: Get.context!,
          barrierDismissible: true,
          builder: (_) {
            return Material(
              type: MaterialType.transparency,
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: <Widget>[
                      PopScope(
                          canPop: true,
                          child: HomeMatchedAgainDialog(otherInfo: otherInfo))
                    ],
                  ),
                ),
              ),
            );
          });
      return;
    }

    if (inRequest) {
      return;
    }
    inRequest = true;
    Api.post((client) {
      return client.bindMika(otherInfo.code ?? '');
    }).then((v) {
      // ssReportSSEEvent("mate_suc");
      setState(() {
        btnStr = "匹配成功";
      });
      Future.delayed(const Duration(seconds: 1)).then((v) {
        userCenter.updateUserinfo().then((success) {
          App.eventBus.fire(HomeRefreshEvent());
          if (success) {
            MessageManager.syncStatusMessage(
                MessageManager.MESSAGE_BIND_SUCCESS,
                targetCode: userCenter.user?.other_user?.code ?? "");
            Future.delayed(const Duration(milliseconds: 500), () {
              MessageManager.syncStatusMessage(
                MessageManager.MESSAGE_ONLINE_FRESH,
              );
            });
            Future.delayed(const Duration(milliseconds: 200), () {
              Get.offNamed(Routes.homeMatch);
            });
            userCenter.syncAllData();
          }
          inRequest = false;
        });
      });
    }).catchError((e) {
      inRequest = false;
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Obx(()=>Container(
          margin: const EdgeInsets.only(left: 14, right: 14),
          child: Stack(
            children: [
              Container(
                child: Container(
                  width: 350.w,
                  height: 348.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                          'assets/images/home_matched_progress_bg.png'),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        margin:
                        const EdgeInsets.only(left:12, top: 55),
                        child: Text('闺闺加载中，99%!',
                          style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              color: ColorUtil.color_54342F
                          ),),
                      ),
                      Container(
                        margin:
                        const EdgeInsets.only(left: 20, right: 20),
                        padding: const EdgeInsets.only(top: 10),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(top: 50.w),
                                    decoration: BoxDecoration(
                                      color: ColorUtil.color_fefcfd,
                                      borderRadius: BorderRadius.circular(18),
                                      image: const DecorationImage(
                                        image: AssetImage(
                                            'assets/images/home_head_bg.png'),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    width: 70.w,
                                    height: 70.w,
                                    padding: const EdgeInsets.all(2),
                                    child: ClipRRect(
                                      borderRadius:
                                      BorderRadius.circular(16),
                                      child: CachedNetworkImage(
                                          imageUrl:
                                          userCenter.rxUser.value?.head ?? '',
                                          errorWidget: (context, error,
                                              stackTrace) {
                                            return Image.asset(
                                                fit: BoxFit.fill,
                                                width: 70.w,
                                                height: 70.w,
                                                assetPath("default_head_1.webp"));
                                          },
                                          fit: BoxFit.fill),
                                    ),
                                  ),
                                  SizedBox(height: 6.h),
                                  Text(
                                    userCenter.rxUser.value?.name ?? '',
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w700,
                                      color: ColorUtil.color_54342F,
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Container(
                                margin: EdgeInsets.only(top: 25.w),
                                height: 70.h,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    AnimatedBuilder(
                                      animation: _animations.elementAt(0),
                                      builder: (context, child) => Opacity(
                                        opacity: _animations.elementAt(0).value,
                                        child: Image.asset(
                                          'assets/images/home_dot_img.png',
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 12.w),
                                    AnimatedBuilder(
                                      animation: _animations.elementAt(1),
                                      builder: (context, child) => Opacity(
                                        opacity: _animations.elementAt(1).value,
                                        child: Image.asset(
                                          'assets/images/home_dot_img.png',
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 12.w),
                                    AnimatedBuilder(
                                      animation: _animations.elementAt(2),
                                      builder: (context, child) => Opacity(
                                        opacity: _animations.elementAt(2).value,
                                        child: Image.asset(
                                          'assets/images/home_dot_img.png',
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                  ],
                                )),
                            Expanded(
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Column(
                                    children: [
                                      Container(
                                        margin: EdgeInsets.only(top: 50.w),
                                        decoration: BoxDecoration(
                                          color: ColorUtil.color_fefcfd,
                                          borderRadius: BorderRadius.circular(18),
                                          image: const DecorationImage(
                                            image: AssetImage(
                                                'assets/images/home_head_bg.png'),
                                            fit: BoxFit.fill,
                                          ),
                                        ),
                                        width: 70.w,
                                        height: 70.w,
                                        padding: const EdgeInsets.all(2),
                                        child: ClipRRect(
                                          borderRadius:
                                          BorderRadius.circular(16),
                                          child: CachedNetworkImage(
                                              imageUrl:
                                              widget.otherInfo.head ?? '',
                                              errorWidget: (context, error,
                                                  stackTrace) {
                                                return Image.asset(
                                                    fit: BoxFit.fill,
                                                    width: 70.w,
                                                    height: 70.w,
                                                    assetPath("default_head_2.webp"));
                                              },
                                              fit: BoxFit.fill),
                                        ),
                                      ),
                                      SizedBox(height: 6.h),
                                      Text(
                                        widget.otherInfo.name ?? '',
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w700,
                                          color: ColorUtil.color_54342F,
                                        ),
                                      )
                                    ],
                                  ),
                                  Positioned(
                                      left: 80.w,
                                      bottom: 80.w,
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Image.asset(
                                            assetPath("my_gm_img.webp"),
                                            width: 25.w,
                                            height: 25.w,
                                            fit: BoxFit.fill,
                                          ),
                                          const Text(
                                            "闺",
                                            style: TextStyle(
                                                fontSize: 12,
                                                color: Color(0xFF7C565B),
                                                fontWeight: FontWeight.w700),
                                          )
                                        ],
                                      ))
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 16),
                        child: GestureDetector(
                          child: Container(
                            width: 182.w,
                            height: 50.w,
                            margin: const EdgeInsets.only(left: 10),
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    'assets/images/button_bg_yellow_183.png'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              btnStr,
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: ColorUtil.color_7C565B,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          onTap: () {
                            _bindMika();
                          },
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        )),
        GestureDetector(
          child: Image.asset(
            'assets/images/login_phone_dialog_close.png',
            fit: BoxFit.fill,
          ),
          onTap: () {
            Get.back();
          },
        )
      ],
    );
  }
}
