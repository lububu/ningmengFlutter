import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:screenshot/screenshot.dart';

import '../constant/ColorUtil.dart';
import '../core/utils/my_toast_util.dart';
import '../user/user_center.dart';

showInteractionGameShareDialog(BuildContext context,
    Uint8List capturedImage,
    String gameName,
    String mikaTip,
    Function onShareWx,
    Function onShareWxFriend,
    Function onShareQQ,
    Function onShareQzone,
    Function onSave,
    {Function(String? msg)? endAction}) {
  showDialog(
      context: Get.context!,
      barrierDismissible: true,
      useSafeArea: false,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: Center(
            child: PopScope(
                canPop: true,
                child: InteractionGameShareDialog(
                    capturedImage: capturedImage,
                    gameName: gameName,
                    mikaTip: mikaTip,
                    onShareQQ: onShareQQ,
                    onShareWx: onShareWx,
                    onShareWxFriend: onShareWxFriend,
                    onShareQzone: onShareQzone,
                    onSave: onSave)),
          ),
        );
      }).then((onValue) {
    endAction?.call(onValue);
  });
}

/// 互动游戏分享弹窗（Mika emoji猜成语、Mika最强大脑、梗图挑战）
class InteractionGameShareDialog extends StatefulWidget {
  Uint8List capturedImage;
  String gameName;
  String mikaTip;
  Function onShareQQ;
  Function onShareWx;
  Function onShareWxFriend;
  Function onShareQzone;
  Function onSave;

  InteractionGameShareDialog(
      {required this.capturedImage,
        required this.gameName,
        required this.mikaTip,
      required this.onShareQQ,
      required this.onShareWx,
      required this.onShareWxFriend,
      required this.onShareQzone,
      required this.onSave,
      Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _InteractionGameShareDialogState(
      capturedImage: capturedImage,
      gameName: gameName,
      onShareQQ: onShareQQ,
      onShareWx: onShareWx,
      onShareWxFriend: onShareWxFriend,
      onShareQzone: onShareQzone,
      onSave: onSave,
    );
  }
}

class _InteractionGameShareDialogState extends State<InteractionGameShareDialog> {
  final ScreenshotController screenshotController = ScreenshotController();
  final UserManager userCenter = Get.find<UserManager>();
  var radius = 22.0;

  Uint8List capturedImage;
  String gameName;
  Function onShareQQ;
  Function onShareWx;
  Function onShareWxFriend;
  Function onShareQzone;
  Function onSave;

  _InteractionGameShareDialogState(
      {required this.capturedImage,
        required this.gameName,
      required this.onShareQQ,
      required this.onShareWx,
      required this.onShareWxFriend,
      required this.onShareQzone,
      required this.onSave});

  @override
  void initState() {
    super.initState();
    ssReportSSEEvent("share_im", parameters: {
      "entrance": "${getGameName()}阅卷完成",
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          child: Column(
            children: [
              SizedBox(
                height: 80.h,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(radius),
                    child: Screenshot(
                      controller: screenshotController,
                      child: Container(
                        width: 300.w,
                        height: 520.h,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/qa_bg_new.png'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 20.h,
                            ),
                            Image.asset(
                              getTitleImg(),
                              width: 180.w,
                              height: 62.h,
                              fit: BoxFit.cover,
                            ),
                            SizedBox(
                              height: 8.h,
                            ),
                            Image.memory(
                              capturedImage,
                              width: 260.w,
                              height: 330.h,
                              fit: BoxFit.fill,
                            ),
                            Container(
                              margin:
                              EdgeInsets.only(left: 12.w, right: 18.w),
                              child: Row(
                                children: [
                                  Image.asset(
                                    getMikaImg(),
                                    width: 90.w,
                                    height: 90.w,
                                  ),
                                  Container(
                                    width: 175.w,
                                    height: 74.h,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.only(
                                        left: 24, right: 12),
                                    decoration: const BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage(
                                            'assets/images/game_answer_tip_bg.png'),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    child: Text(
                                      '${widget.mikaTip == '' ? '' : '${widget.mikaTip}\n'}你觉得这题该怎么答呢？',
                                      style: TextStyle(
                                          fontSize: 10.sp,
                                          color: ColorUtil.color_845D5B,
                                          fontWeight: FontWeight.w700),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    )),
              ),
            ],
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.only(left: 26, right: 26, bottom: 12),
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/share_bottom_group_bg.webp'),
                fit: BoxFit.fitWidth,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/qa_share_wx.png',
                            width: 46.w,
                            height: 46.h,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            height: 6.h,
                          ),
                          Text(
                            '微信',
                            style: TextStyle(
                                color: ColorUtil.color_54342F,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      onTap: () {
                        _save(0);
                      },
                    ),
                    GestureDetector(
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/qa_share_wx_friend.png',
                            width: 46.w,
                            height: 46.h,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            height: 6.h,
                          ),
                          Text(
                            '朋友圈',
                            style: TextStyle(
                                color: ColorUtil.color_54342F,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      onTap: () {
                        _save(1);
                      },
                    ),
                    GestureDetector(
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/qa_share_qq.png',
                            width: 46.w,
                            height: 46.h,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            height: 6.h,
                          ),
                          Text(
                            'QQ',
                            style: TextStyle(
                                color: ColorUtil.color_54342F,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      onTap: () {
                        _save(2);
                      },
                    ),
                    GestureDetector(
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/qa_share_qzone.png',
                            width: 46.w,
                            height: 46.h,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            height: 6.h,
                          ),
                          Text(
                            '空间',
                            style: TextStyle(
                                color: ColorUtil.color_54342F,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      onTap: () {
                        _save(3);
                      },
                    ),
                    GestureDetector(
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/qa_share_save.png',
                            width: 46.w,
                            height: 46.h,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            height: 6.h,
                          ),
                          Text(
                            '保存本地',
                            style: TextStyle(
                                color: ColorUtil.color_54342F,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      onTap: () {
                        _save(4);
                      },
                    )
                  ],
                )
              ],
            ),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 120.h,
          child: GestureDetector(
            child: Container(
              padding: EdgeInsets.only(right: 12.w, top: 12.h, bottom: 12.h),
              color: Colors.transparent,
              child: Image.asset(
                'assets/images/share_close.png',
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

  /// 重新截图回传
  /// clickType（点击类型）：0微信、1朋友圈、2qq、3空间、4本地
  _save(int clickType) {
    screenshotController
        .capture(delay: const Duration(milliseconds: 50))
        .then((capturedImage) async {
      switch (clickType) {
        case 0:
          widget.onShareWx(capturedImage);
          break;
        case 1:
          widget.onShareWxFriend(capturedImage);
          break;
        case 2:
          widget.onShareQQ(capturedImage);
          break;
        case 3:
          widget.onShareQzone(capturedImage);
          break;
        case 4:
          widget.onSave(capturedImage);
          break;
      }
    }).catchError((onError) {
      MyToastUtil.showFormalToast(onError);
    });
  }

  /// 获取mika图片
  String getMikaImg() {
    var img = "";
    if (userCenter.user?.inBaby() == true) {
      img = 'assets/images/game_answer_yr_img.png';
    } else {
      switch (userCenter.user?.mika?.level) {
        case 1:
          img = 'assets/images/game_answer_youer_img.png';
          break;
        case 2:
          img = 'assets/images/game_answer_sn_img.png';
          break;
        case 3:
          img = 'assets/images/game_answer_qn_img.png';
          break;
      }
    }
    return img;
  }

  /// 获取标题图片
  String getTitleImg() {
    var img = "";
    switch (gameName) {
      case 'guess':
        img = 'assets/images/guess_share_title_img.webp';
        break;
      case 'turn':
        img = 'assets/images/turn_share_title_img.webp';
        break;
      case 'networkImagesChallenge':
        img = 'assets/images/network_images_challenge_share_title_img.webp';
        break;
      case 'brainSprint':
        img = 'assets/images/brain_sprint_title_img.webp';
        break;
    }
    return img;
  }

  /// 获取游戏名称
  String getGameName() {
    var name = "";
    switch (gameName) {
      case 'guess':
        name = 'emoji猜成语';
        break;
      case 'turn':
        name = '最强大脑';
        break;
      case 'networkImagesChallenge':
        name = '梗图挑战';
        break;
      case 'brainSprint':
        name = '脑力全开';
        break;
    }
    return name;
  }
}
