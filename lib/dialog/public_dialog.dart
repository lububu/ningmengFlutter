import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/utils/utils.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

import '../constant/ColorUtil.dart';
import '../core/widget/gain_rewards/number_bounce_counter.dart';
import '../net/api.dart';
import '../utils/Analytics.dart';

/// 通用对话框，有桃心样式（身份证羁绊值、鱼干商店贡献度/败家度）
showPublicDescribeDialog(BuildContext context, String msgStr,
    {bool showCloseBtn = true}) {
  showDialog(
      context: context,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
            canPop: true,
            child: PublicDescribeDialog(
              msg: msgStr,
            ));
      });
}

/// 通用对话框，晕圈样式（查看UI退出登录）
showPublicDizzyDialog(BuildContext context, String msgStr, String cancelStr,
    String confirmStr, Function onCancel, Function onConfirm,
    {bool showCloseBtn = true}) {
  showDialog(
      context: context,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
            canPop: true,
            child: PublicDizzyDialog(
              msg: msgStr,
              cancelStr: cancelStr,
              confirmStr: confirmStr,
              onCancel: onCancel,
              onConfirm: onConfirm,
              isShowCloseBtn: showCloseBtn,
            ));
      });
}

/// 个性化说明弹窗
showRecommendDialog(BuildContext context) {
  showDialog(
      context: context,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(canPop: true, child: RecommendDialog());
      });
}

/// 通用对话框，删除样式（查看UI装修回收）
showPublicDeteleDialog(BuildContext context, String msgStr, String cancelStr,
    String confirmStr, Function onCancel, Function onConfirm,
    {String? icon}) {
  showDialog(
      context: context,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
            canPop: true,
            child: PublicDeleteDialog(
              msg: msgStr,
              cancelStr: cancelStr,
              confirmStr: confirmStr,
              onCancel: onCancel,
              onConfirm: onConfirm,
              icon: icon,
            ));
      });
}

/// 通用对话框，小鸟样式（查看UI保存日记）
showPublicBirdDialog(
  BuildContext context,
  String msgStr,
  String cancelStr,
  String confirmStr,
  Function onCancel,
  Function onConfirm,
) {
  showDialog(
      context: context,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
            canPop: true,
            child: PublicBirdDialog(
              msg: msgStr,
              cancelStr: cancelStr,
              confirmStr: confirmStr,
              onCancel: onCancel,
              onConfirm: onConfirm,
            ));
      });
}

/// 你画我猜对话框
showPaintingDialog(String title) {
  Future.microtask(() {
    // 延迟到事件循环结束
    if (Get.isDialogOpen == false) {
      // 避免重复打开
      Get.dialog(PaintingDialog(title),
          barrierDismissible: true, name: 'PaintingDialog');
    }
  });
}

/// 关闭你画我猜对话框
closePaintingDialog() {
  if (Get.isDialogOpen == true &&
      Get.rawRoute?.settings.name == 'PaintingDialog') {
    Get.back();
  }
}

/// 你画我猜答题反馈对话框
showAnswerFeedbackDialog(String title) {
  Future.microtask(() {
    // 延迟到事件循环结束
    if (Get.isDialogOpen == false) {
      // 避免重复打开
      Get.dialog(AnswerFeedbackDialog(title),
          barrierDismissible: false, name: 'AnswerFeedbackDialog');
    }
  });
}

/// 关闭你画我猜答题反馈对话框
closeAnswerFeedbackDialog() {
  if (Get.isDialogOpen == true &&
      Get.rawRoute?.settings.name == 'AnswerFeedbackDialog') {
    Get.back();
  }
}

/// 你画我猜阅卷对话框
showPaintingGradingPapersDialog() {
  Future.microtask(() {
    // 延迟到事件循环结束
    if (Get.isDialogOpen == false) {
      // 避免重复打开
      Get.dialog(PaintingGradingPapersDialog(),
          barrierDismissible: false, name: 'PaintingGradingPapersDialog');
    }
  });
}

/// 关闭你画我猜对话框
closePaintingGradingPapersDialog() {
  if (Get.isDialogOpen == true &&
      Get.rawRoute?.settings.name == 'PaintingGradingPapersDialog') {
    Get.back();
  }
}

/// 通用对话框，Lottie动画
showPublicProgressDialog(BuildContext context) {
  showDialog(
      context: context,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(canPop: false, child: PublicProgressDialog());
      });
}

/// 通用对话框，Lottie动画，网络请求用
showPublicNetWorkProgressDialog() {
  Future.microtask(() {
    // 延迟到事件循环结束
    if (Get.rawRoute?.settings.name != 'PublicNetWorkProgressDialog') {
      // 避免重复打开
      Get.dialog(PublicNetWorkProgressDialog(),
          barrierDismissible: false, name: 'PublicNetWorkProgressDialog');
    }
  });
}

/// 通用对话框，Lottie动画，网络请求用
closePublicNetWorkProgressDialog() {
  if (Get.isDialogOpen == true &&
      Get.rawRoute?.settings.name == 'PublicNetWorkProgressDialog') {
    Get.back();
  }
}

/// 关闭权限样式通用对话框
closePublicPermissionDialog() {
  if (Get.isDialogOpen == true &&
      Get.rawRoute?.settings.name == 'PublicPermissionDialog') {
    Get.back();
  }
}

/// 通用对话框，权限样式
Future showPublicPermissionDialog(
  BuildContext context,
  String msgStr,
  String cancelStr,
  String confirmStr,
  bool isShowSelectWidget,
  Function onCancel,
  Function onConfirm,
) {
  return Get.dialog(
      PopScope(
          canPop: true,
          child: PublicPermissionDialog(
            msg: msgStr,
            cancelStr: cancelStr,
            confirmStr: confirmStr,
            isShowSelectWidget: isShowSelectWidget,
            onCancel: onCancel,
            onConfirm: onConfirm,
          )),
      barrierDismissible: true,
      name: 'PublicPermissionDialog');
}

class RecommendDialog extends Dialog {
  RecommendDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 34, right: 34),
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(
                    top: 46, bottom: 46, left: 38, right: 38),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/recommend_dialog_bg.png'),
                    fit: BoxFit.fill, // 完全填充
                  ),
                ),
                child: Text(
                  '我们可能会基于您在我们App内的行为数据或其他信息，形成您的个性化标签，推测您可能感兴趣的广告内容，在广告投放过程中，广告主提供广告内容并选择特定标签人群，我们根据广告主的选择，在App内展示其提供的广告内容给相应人群。如果您不愿接收个性广告服务您可以选择关闭该设置如您关闭此设置,您在我们App内看到的广告数量可能不会减少，但与您的相关度将会降低。',
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_845D5B,
                      decoration: TextDecoration.none,
                      height: 1.8),
                ),
              ),
              Positioned(
                bottom: 6,
                left: 4,
                child: Image.asset(
                  'assets/images/login_dialog_one_img1.webp',
                  fit: BoxFit.fill,
                  width: 33.w,
                  height: 31.w,
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Image.asset(
                  'assets/images/login_dialog_one_img2.webp',
                  fit: BoxFit.fill,
                  width: 55.w,
                  height: 56.w,
                ),
              )
            ],
          ),
        ),
        GestureDetector(
          child: Container(
            width: 80.w,
            alignment: Alignment.center,
            color: Colors.transparent,
            margin: const EdgeInsets.only(top: 14),
            padding: const EdgeInsets.only(bottom: 10),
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
    );
  }
}

class PublicDizzyDialog extends Dialog {
  String msg;
  String cancelStr;
  String confirmStr;
  bool isShowCloseBtn;
  Function onCancel;
  Function onConfirm;

  PublicDizzyDialog(
      {required this.msg,
      required this.cancelStr,
      required this.confirmStr,
      required this.onCancel,
      required this.onConfirm,
      this.isShowCloseBtn = true,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 34, right: 34),
          child: Stack(
            children: [
              Container(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 66, bottom: 40),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage('assets/images/login_dialog_one_bg.webp'),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Container(
                            width: 50.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                              color: ColorUtil.color_FEDC9A,
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(
                                bottom: 4, left: 48, right: 48),
                            child: Text(
                              msg,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  fontSize: 16.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'jcytFont',
                                  height: 1.5),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 36.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            child: Container(
                              width: 110.w,
                              height: 44.h,
                              margin: const EdgeInsets.only(right: 15),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/login_dialog_one_left_btn.webp'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                cancelStr,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            onTap: () {
                              Get.back();
                              onCancel();
                            },
                          ),
                          GestureDetector(
                            child: Container(
                              width: 110.w,
                              height: 44.h,
                              margin: const EdgeInsets.only(left: 15),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/login_dialog_one_right_btn.webp'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                confirmStr,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            onTap: () {
                              Get.back();
                              onConfirm();
                            },
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 6,
                left: 4,
                child: Image.asset(
                  'assets/images/login_dialog_one_img1.webp',
                  fit: BoxFit.fill,
                  width: 33.w,
                  height: 31.w,
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Image.asset(
                  'assets/images/login_dialog_one_img2.webp',
                  fit: BoxFit.fill,
                  width: 55.w,
                  height: 56.w,
                ),
              )
            ],
          ),
        ),
        Visibility(
          visible: isShowCloseBtn,
          child: SizedBox(
            height: 18.h,
          ),
        ),
        Visibility(
          visible: isShowCloseBtn,
          child: GestureDetector(
            child: Container(
              width: 80.w,
              alignment: Alignment.center,
              color: Colors.transparent,
              padding: const EdgeInsets.only(bottom: 10),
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
          ),
        )
      ],
    );
  }
}

class PublicDeleteDialog extends Dialog {
  String msg;
  String cancelStr;
  String confirmStr;
  Function onCancel;
  Function onConfirm;
  String? icon;

  PublicDeleteDialog(
      {required this.msg,
      required this.cancelStr,
      required this.confirmStr,
      required this.onCancel,
      required this.onConfirm,
      Key? key,
      this.icon})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 34, right: 34),
          child: Stack(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 24),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 66, bottom: 40),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage('assets/images/login_dialog_one_bg.webp'),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Container(
                            width: 50.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                              color: ColorUtil.color_FEDC9A,
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(
                                bottom: 4, left: 48, right: 48),
                            child: Text(
                              msg,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  fontSize: 16.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'jcytFont',
                                  height: 1.5),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 36.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            child: Container(
                              width: 110.w,
                              height: 44.h,
                              margin: const EdgeInsets.only(right: 15),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/login_dialog_one_left_btn.webp'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                cancelStr,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            onTap: () {
                              Get.back();
                              onCancel();
                            },
                          ),
                          GestureDetector(
                            child: Container(
                              width: 110.w,
                              height: 44.h,
                              margin: const EdgeInsets.only(left: 15),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/login_dialog_one_right_btn.webp'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                confirmStr,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            onTap: () {
                              Get.back();
                              onConfirm();
                            },
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 22,
                child: Image.asset(
                  'assets/images/login_dialog_one_delete.png',
                  fit: BoxFit.fill,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 18.h,
        ),
        GestureDetector(
          child: Container(
            width: 80.w,
            alignment: Alignment.center,
            color: Colors.transparent,
            padding: const EdgeInsets.only(bottom: 10),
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
    );
  }
}

class PublicBirdDialog extends Dialog {
  String msg;
  String cancelStr;
  String confirmStr;
  Function onCancel;
  Function onConfirm;

  PublicBirdDialog(
      {required this.msg,
      required this.cancelStr,
      required this.confirmStr,
      required this.onCancel,
      required this.onConfirm,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 34, right: 34),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 44),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 66, bottom: 40),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage('assets/images/login_dialog_one_bg.webp'),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Container(
                            width: 50.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                              color: ColorUtil.color_FEDC9A,
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(
                                bottom: 4, left: 48, right: 48),
                            child: Text(
                              msg,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  fontSize: 16.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'jcytFont',
                                  height: 1.5),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 36.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            child: Container(
                              width: 110.w,
                              height: 44.h,
                              margin: const EdgeInsets.only(right: 15),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/login_dialog_one_left_btn.webp'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                cancelStr,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            onTap: () {
                              Get.back();
                              onCancel();
                            },
                          ),
                          GestureDetector(
                            child: Container(
                              width: 110.w,
                              height: 44.h,
                              margin: const EdgeInsets.only(left: 15),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/login_dialog_one_right_btn.webp'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                confirmStr,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            onTap: () {
                              Get.back();
                              onConfirm();
                            },
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                child: Image.asset(
                  'assets/images/login_dialog_one_bird.png',
                  fit: BoxFit.fill,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 18.h,
        ),
        GestureDetector(
          child: Container(
            width: 80.w,
            alignment: Alignment.center,
            color: Colors.transparent,
            padding: const EdgeInsets.only(bottom: 10),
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
    );
  }
}

class UnlockPageController extends GetxController {
  var fishCount = 0.obs;

  @override
  void onInit() {
    fishCount.value = globalStoreData.fishCount.value;
    super.onInit();
  }

  _unLockRoom() {
    Api.post((client) => client.buyRoom()).then((v) {
      if (v != null) {
        fishCount.value = v.fish;
        globalStoreData.fishCount.value = v.fish;
        ssReportSSEEvent("room_page_suc",
            parameters: {"room_number_suc": v!.room});
        Future.delayed(const Duration(milliseconds: 400), () {
          Get.back(result: v!.room);
        });
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast("解锁失败:${e.msg}");
      } else {
        MyToastUtil.showFormalToast("解锁失败:${e.toString()}");
      }
    });
  }
}

class UnlockRoomDialog extends Dialog {
  int fish = 0;

  UnlockRoomDialog(this.fish, {Key? key}) : super(key: key);
  UnlockPageController controller = Get.put(UnlockPageController());

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Align(
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.only(left: 34, right: 34),
                child: Stack(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 38),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.only(top: 60, bottom: 30),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/images/login_dialog_one_bg.webp'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "解锁新房间",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                decoration: TextDecoration.none,
                                fontSize: 16.sp,
                                color: ColorUtil.color_7D565B,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'jcytFont',
                              ),
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Text(
                              "快为Mika建造大别墅吧~",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                decoration: TextDecoration.none,
                                fontSize: 16.sp,
                                color: ColorUtil.color_7D565B,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'jcytFont',
                              ),
                            ),
                            SizedBox(
                              height: 29.h,
                            ),
                            GestureDetector(
                              onTap: () {
                                controller._unLockRoom();
                              }.myThrottle(milliseconds: 3000),
                              child: Container(
                                width: 152.w,
                                height: 45.h,
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    centerSlice: Rect.fromLTRB(50, 0, 60, 44),
                                    image: AssetImage(
                                        'assets/images/login_dialog_one_right_btn.webp'),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Row(
                                  spacing: 6.w,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Image.asset(
                                        width: 24.w,
                                        height: 24.w,
                                        assetPath("fish_icon.png")),
                                    Text(
                                      "${fish}",
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        color: ColorUtil.color_7D565B,
                                        fontWeight: FontWeight.w700,
                                        decoration: TextDecoration.none,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topCenter,
                      child: Image.asset(
                        'assets/images/unlock_room_dialog_icon.png',
                        fit: BoxFit.fill,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 18.h,
              ),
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
          ),
        ),
        Positioned(
            right: 20,
            top: 20,
            child: GestureDetector(
              onTap: () {
                Get.toNamed(Routes.fishStore,preventDuplicates: false);
              },
              child: FishCountWidget(),
            ))
      ],
    );
  }
}

class FishCountWidget extends StatelessWidget {
  UnlockPageController controller = Get.find<UnlockPageController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Container(
            height: 32.w,
            margin: EdgeInsets.only(left: 10.w),
            padding: EdgeInsets.only(left: 40.w, right: 8.w),
            decoration: BoxDecoration(
              color: ColorUtil.color_FFFBF5,
              border: Border.all(
                color: ColorUtil.color_7C565B,
                width: 2.w, // 边框宽度
              ),
              borderRadius: const BorderRadius.all(Radius.circular(18)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Obx(() => RollingText(
                      num: controller.fishCount.value,
                    )),
                SizedBox(
                  width: 10.w,
                ),
                Image.asset(
                  'assets/images/task_add.png',
                  fit: BoxFit.fill,
                )
              ],
            ),
          ),
          Container(
            width: 42.w,
            height: 42.w,
            decoration: BoxDecoration(
              color: ColorUtil.color_FFFBF5,
              border: Border.all(
                color: ColorUtil.color_7C565B,
                width: 2.w, // 边框宽度
              ),
              borderRadius: const BorderRadius.all(Radius.circular(99)),
            ),
            child: Image.asset(
              'assets/images/task_yg.png',
              fit: BoxFit.fill,
            ),
          )
        ],
      ),
    );
  }
}

class PublicProgressDialog extends Dialog {
  PublicProgressDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        LottieBuilder.asset(
          width: 130.w,
          height: 130.h,
          "assets/lottie/progress/data.json",
          repeat: true,
        )
      ],
    );
  }
}

class AnswerFeedbackDialog extends StatefulWidget {
  final String title;

  AnswerFeedbackDialog(this.title, {Key? key}) : super(key: key);

  @override
  State<AnswerFeedbackDialog> createState() => _AnswerFeedbackDialogState();
}

class _AnswerFeedbackDialogState extends State<AnswerFeedbackDialog>
    with SingleTickerProviderStateMixin {
  final ShakeAnimationController shakeAnimationController =
      ShakeAnimationController();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 500), () {
      shakeAnimationController.start();
    });
  }

  @override
  void dispose() {
    shakeAnimationController.removeListener();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 使用旋转过渡实现摇摆
    return ShakeAnimationWidget(
      ///抖动控制器
      shakeAnimationController: shakeAnimationController,

      ///微旋转的抖动
      shakeAnimationType: ShakeAnimationType.LeftRightShake,

      ///设置不开启抖动
      isForward: false,

      ///默认为 0 无限执行
      shakeCount: 1,

      ///抖动的幅度 取值范围为[0,1]
      shakeRange: 0.2,

      ///执行抖动动画的子Widget
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            widget.title == '猜对咯'
                ? 'assets/images/caidui_img.png'
                : 'assets/images/caizuo_img.png',
            fit: BoxFit.fill,
          ),
          SizedBox(
            height: 12.h,
          ),
          Visibility(
            visible: widget.title.isNotEmpty,
            child: Text(
              widget.title,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                decoration: TextDecoration.none,
              ),
            ),
          )
        ],
      ),
    );
  }
}

class PaintingDialog extends Dialog {
  String title;

  PaintingDialog(this.title, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        LottieBuilder.asset(
          width: 130.w,
          height: 130.h,
          "assets/lottie/painting/data.json",
          repeat: true,
        ),
        Visibility(
          visible: title.isNotEmpty,
          child: Text(
            title,
            style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                decoration: TextDecoration.none),
          ),
        )
      ],
    );
  }
}

class PaintingGradingPapersDialog extends Dialog {
  PaintingGradingPapersDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        LottieBuilder.asset(
          width: 130.w,
          height: 130.h,
          "assets/lottie/grading_papers/data.json",
          repeat: true,
        ),
        Text(
          "阅卷中…",
          style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              decoration: TextDecoration.none),
        )
      ],
    );
  }
}

class PublicNetWorkProgressDialog extends Dialog {
  PublicNetWorkProgressDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 250.h,
        ),
        LottieBuilder.asset(
          width: 130.w,
          height: 130.h,
          "assets/lottie/progress/data.json",
          repeat: true,
        ),
        /*Text(
          'Loading...',
          style: TextStyle(
              color: Colors.white,
              fontSize: 14.sp,
              decoration: TextDecoration.none),
        )*/
      ],
    );
  }
}

class PublicPermissionDialog extends Dialog {
  String msg;
  String cancelStr;
  String confirmStr;
  bool isShowSelectWidget;
  Function onCancel;
  Function onConfirm;

  PublicPermissionDialog(
      {required this.msg,
      required this.cancelStr,
      required this.confirmStr,
      required this.isShowSelectWidget,
      required this.onCancel,
      required this.onConfirm,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 45, left: 32, right: 32),
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: ColorUtil.color_EBBD72,
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
              child: Text(
                msg,
                style: TextStyle(
                  color: ColorUtil.color_54342F,
                  fontSize: 14.sp,
                  decoration: TextDecoration.none,
                ),
              ),
            )
          ],
        ),
        SizedBox(
          height: 134.h,
        ),
        Visibility(
          visible: isShowSelectWidget,
          child: Container(
            margin: const EdgeInsets.only(left: 34, right: 34),
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 66, bottom: 40),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage('assets/images/login_dialog_one_bg.webp'),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Container(
                            width: 50.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                              color: ColorUtil.color_FEDC9A,
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(
                                bottom: 4, left: 48, right: 48),
                            child: Text(
                              "为正常使用该功能，请前往系统设置中获取权限",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  fontSize: 16.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'jcytFont',
                                  height: 1.5),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 36.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            child: Container(
                              width: 110.w,
                              height: 44.h,
                              margin: const EdgeInsets.only(right: 15),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/login_dialog_one_left_btn.webp'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                cancelStr,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            onTap: () {
                              Get.back();
                              onCancel();
                            },
                          ),
                          GestureDetector(
                            child: Container(
                              width: 110.w,
                              height: 44.h,
                              margin: const EdgeInsets.only(left: 15),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/login_dialog_one_right_btn.webp'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                confirmStr,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            onTap: () {
                              Get.back();
                              onConfirm();
                            },
                          )
                        ],
                      )
                    ],
                  ),
                ),
                Positioned(
                  bottom: 6,
                  left: 4,
                  child: Image.asset(
                    'assets/images/login_dialog_one_img1.webp',
                    fit: BoxFit.fill,
                    width: 33.w,
                    height: 31.w,
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(
                    'assets/images/login_dialog_one_img2.webp',
                    fit: BoxFit.fill,
                    width: 55.w,
                    height: 56.w,
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class PublicDescribeDialog extends Dialog {
  String msg;

  PublicDescribeDialog({required this.msg, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 34, right: 34),
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                height: 250.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                        'assets/images/login_dialog_one_bg_new.webp'),
                    fit: BoxFit.fill, // 完全填充
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      margin:
                          const EdgeInsets.only(left: 32, right: 32, top: 60),
                      child: Text(
                        msg,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            decoration: TextDecoration.none,
                            fontSize: 16.sp,
                            color: ColorUtil.color_7D565B,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'jcytFont',
                            height: 1.5),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 0,
                top: 60.h,
                child: GestureDetector(
                  child: Container(
                    color: Colors.transparent,
                    padding:
                        const EdgeInsets.only(right: 16, top: 16, left: 16),
                    child: Image.asset(
                      'assets/images/greet_write_diary_close.webp',
                      width: 24.w,
                      height: 24.w,
                    ),
                  ),
                  onTap: () {
                    Get.back();
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
