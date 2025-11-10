import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:screenshot/screenshot.dart';

import '../constant/ColorUtil.dart';
import '../core/utils/my_toast_util.dart';

showQaCompleteDialog(
    BuildContext context,
    Uint8List capturedImage,
    Function onShareWx,
    Function onShareWxFriend,
    Function onShareQQ,
    Function onShareQzone,
    Function onSave) {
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
                child: QaCompleteDialog(
                    capturedImage: capturedImage,
                    onShareQQ: onShareQQ,
                    onShareWx: onShareWx,
                    onShareWxFriend: onShareWxFriend,
                    onShareQzone: onShareQzone,
                    onSave: onSave)),
          ),
        );
      });
}

/// 问答分享弹窗
class QaCompleteDialog extends StatefulWidget {
  Function onShareQQ;
  Function onShareWx;
  Function onShareWxFriend;
  Function onShareQzone;
  Function onSave;
  Uint8List capturedImage;

  QaCompleteDialog(
      {required this.onShareQQ,
      required this.onShareWx,
      required this.onShareWxFriend,
      required this.onShareQzone,
      required this.onSave,
      required this.capturedImage,
      Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _QaCompleteDialogState(capturedImage: capturedImage);
  }
}

class _QaCompleteDialogState extends State<QaCompleteDialog> {
  final ScreenshotController screenshotController = ScreenshotController();
  var radius = 22.0;

  Uint8List capturedImage;

  _QaCompleteDialogState({
    required this.capturedImage,
  });

  @override
  void initState() {
    super.initState();
    ssReportSSEEvent("share_im", parameters: {
      "entrance": "Mika你问我猜阅卷完成",
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding:
              const EdgeInsets.only(bottom: 0, left: 24, right: 24, top: 24),
          child: Column(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(radius),
                      child: Screenshot(
                        controller: screenshotController,
                        child: Container(
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            color: Colors.white,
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
                              Text(
                                'Mika你问我猜',
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w700,
                                    color: ColorUtil.color_7C565B),
                              ),
                              Image.memory(capturedImage)
                            ],
                          ),
                        ),
                      )),
                ),
              ),
              SizedBox(
                height: 160.h,
              )
            ],
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.only(left: 24, right: 24, bottom: 12),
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
                            'assets/images/qa_share_qq.png',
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
                            '本地',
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

  /// 重新截图回传，截图时将圆角设置为0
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
}
