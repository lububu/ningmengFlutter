import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/app.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/save_to_album.dart';
import 'package:mika/utils/share_util.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';
import 'package:screenshot/screenshot.dart';

import '../../../../utils/utils.dart';
import '../../../utils/Analytics.dart';

///分享图片弹窗
class SharePoisonWidget extends StatefulWidget {
  SharePoisonWidget({Key? key}) : super(key: key);

  ///图片数据

  @override
  State<StatefulWidget> createState() {
    return SharePoisonDialogState();
  }
}

class SharePoisonDialogState extends State<SharePoisonWidget> {
  final UserManager userManager = Get.find<UserManager>();

  final ScreenshotController screenshotController = ScreenshotController();
  var signTime = "";
  var bgAlpha = 0.0;

  @override
  void initState() {
    super.initState();
    ssReportSSEEvent("share_im", parameters: {
      "entrance": "女巫的毒药邀请",
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        bgAlpha = 1;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Stack(
      fit: StackFit.expand,
      children: [
        AnimatedOpacity(
          opacity: bgAlpha,
          duration: const Duration(milliseconds: 250),
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [
                  0.0,
                  0.25,
                  0.75,
                  1,
                ],
                colors: [
                  Color(0xde000000),
                  Color(0xde43344d),
                  Color(0xde523E65),
                  Color(0xde2E2534),
                  // Color(0xde634b77),
                ],
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Container(
            color: Colors.transparent,
          ),
        ),
        Positioned(
          left: -10000,
          child: Screenshot(
            controller: screenshotController,
            child: Container(
              color: Colors.black,
              width: 327.w,
              height: 458.w,
              child: buildShareContent(),
            ),
          ),
        ),
        Center(
          child: Container(
            margin: EdgeInsets.only(bottom: 150.w),
            width: 327.w,
            height: 458.w,
            child: buildShareContent(),
          ),
        ),
        AnimatedPositioned(
          left: 0,
          right: 0,
          duration: const Duration(milliseconds: 300),
          bottom: 0,
          child: Stack(
            children: [
              Image.asset(
                  width: 375.w,
                  height: 277.w,
                  assetPath("poison_share_bottom_bg.webp")),
              Positioned(
                  right: 25.w,
                  top: 94.w,
                  child: TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Container(
                        padding: EdgeInsets.all(5.w),
                        child: Image.asset(
                            width: 30.w,
                            height: 30.w,
                            fit: BoxFit.fill,
                            assetPath("poison_share_close.webp")),
                      ))),
              Positioned(
                  left: 33.w,
                  right: 33.w,
                  bottom: 24.w,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildShareIcon("微信", "share_wx_icon.png", () {
                        _shareCertificate(context, 0);
                      }),
                      _buildShareIcon("QQ", "share_qq_icon.png", () {
                        _shareCertificate(context, 1);
                      }),
                      _buildShareIcon("本地", "share_save_icon.png", () {
                        _shareCertificate(context, 2);
                      }),
                      _buildShareIcon("发一条哔哔", "poison_share_send_chat.webp",
                          () async {
                        RCIMIWTextMessage? message =
                            await App.engine?.createTextMessage(
                          RCIMIWConversationType.private,
                          userManager.user?.other_user?.code ?? "",
                          null,
                          "快来女巫的毒药与我一战",
                        );
                        if (message == null) {
                          MyToastUtil.showFormalToast("消息发送失败啦");
                          return;
                        }
                        await App.engine?.sendMessage(message,
                            callback: RCIMIWSendMessageCallback(
                                onMessageSaved: (msg) {},
                                onMessageSent:
                                    (int? code, RCIMIWMessage? result) {
                                  if (code == 0) {
                                    MyToastUtil.showFormalToast("发送哔哔消息成功！");
                                  }
                                }));
                      })
                    ],
                  ))
            ],
          ),
        )
      ],
    ));
  }

  _buildShareIcon(String title, String iconName, Function action) {
    return GestureDetector(
      onTap: () => action(),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 5,
          children: [
            Image.asset(
              assetPath(iconName),
              width: 43.w,
              height: 43.w,
              fit: BoxFit.fill,
            ),
            Text(
              title,
              style: TextStyle(
                  decoration: TextDecoration.none,
                  fontSize: 11.sp,
                  color: ColorUtil.color_54342F),
            ),
          ]),
    );
  }

  _reportShareClick(String type) {
    ssReportSSEEvent("share_ck",
        parameters: {"entrance": "女巫的毒药邀请", "name": type});
  }

  _shareCertificate(BuildContext context, int type) async {
    // final data = await screenshotController.capture();
    final data = await screenshotController.capture(
      delay: const Duration(milliseconds: 200),
      pixelRatio: 3.0,
    );

    if (data == null) {
      MyToastUtil.showFormalToast("图片保存失败拉");
      return;
    }
    print("分享");
    switch (type) {
      case 0:
        {
          _reportShareClick("微信");
          //将图片数据保存到本地文件夹，不用放到相册里边
          final path = await SaveToAlbum.saveImageToPrivateDir(data);

          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToWx(File(path!));
          }
          break;
        }
      case 1:
        {
          _reportShareClick("qq");
          final path = await SaveToAlbum.saveImageToPrivateDir(data);

          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToQQ(File(path!));
          }

          break;
        }
      case 2:
        {
          _reportShareClick("保存");
          SaveToAlbum.onSaveScreenshot(context, data);
          break;
        }
    }
  }

  buildShareContent() {
    return Stack(
      children: [
        Image.asset(assetPath("poison_share_content_bg.webp")),
        Positioned(
            left: 0,
            right: 0,
            bottom: 126.w,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 10.w,
              children: [
                Image.asset(
                    width: 135.w,
                    height: 60.w,
                    assetPath("poison_share_title.webp")),
                Text("${userManager.user?.name ?? ""}在mika等你\n快来上线一战，我们决战到天明！",
                    textAlign: TextAlign.center,
                    strutStyle: StrutStyle(leading: 1.3),
                    style: TextStyle(
                        decoration: TextDecoration.none,
                        fontSize: 16.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontFamily: FontFamily.jcytFont)),
              ],
            ))
      ],
    );
  }
}
