import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:screenshot/screenshot.dart';

import '../constant/ColorUtil.dart';
import '../core/utils/my_toast_util.dart';

showGrowFootprintShareDialog(BuildContext context, Uint8List capturedImage,
    Function onShareWx,
    Function onShareWxFriend,
    Function onShareQQ,
    Function onShareQzone,
    Function onSave) {
  showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: ColorUtil.color_373633,
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: PopScope(
              canPop: true,
              child: GrowFootprintShareDialog(
                  capturedImage: capturedImage,
                  onShareQQ: onShareQQ,
                  onShareWx: onShareWx,
                  onShareWxFriend: onShareWxFriend,
                  onShareQzone: onShareQzone,
                  onSave: onSave)),
        );
      });
}

/// 成长足迹分享弹窗
class GrowFootprintShareDialog extends StatefulWidget {
  Function onShareQQ;
  Function onShareWx;
  Function onShareWxFriend;
  Function onShareQzone;
  Function onSave;
  Uint8List capturedImage;

  GrowFootprintShareDialog(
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
    return _GrowFootprintShareDialogState(
        onShareQQ: onShareQQ,
        onShareWx: onShareWx,
        onSave: onSave,
        capturedImage: capturedImage);
  }
}

class _GrowFootprintShareDialogState extends State<GrowFootprintShareDialog> {
  final ScreenshotController screenshotController = ScreenshotController();
  var radius = 22.0;

  Function onShareQQ;
  Function onShareWx;
  Function onSave;
  Uint8List capturedImage;

  _GrowFootprintShareDialogState(
      {required this.capturedImage,
      required this.onShareQQ,
      required this.onShareWx,
      required this.onSave});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 14, left: 24, right: 24),
      child: Column(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Center(
                child: AspectRatio(
                  aspectRatio: 3 / 4, // 关键：设置3:4的比例
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(radius),
                      child: Screenshot(
                        controller: screenshotController,
                        child: Container(
                          // 移除了高度限制，由AspectRatio控制
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            image: DecorationImage(
                              image: AssetImage('assets/images/czzj_bg.png'),
                              fit: BoxFit.cover, // 更改为cover以更好地适应比例
                            ),
                          ),
                          child: Container(
                            margin: const EdgeInsets.all(20),
                            child: Image.memory(
                              capturedImage,
                              fit: BoxFit.fill, // 内部图片也使用cover适应
                            ),
                          ),
                        ),
                      )),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 14.h,
          ),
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
                          color: Colors.white,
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
                          color: Colors.white,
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
                          color: Colors.white,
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
                          color: Colors.white,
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
                          color: Colors.white,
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
