import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/app.dart';
import 'package:mika/core/utils/math_utils.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';
import 'package:mika/utils/save_to_album.dart';
import 'package:mika/utils/share_util.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/phone/logic.dart';
import 'package:mika/view/phone/widget/widget/custom_pie_chart.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';
import 'package:screenshot/screenshot.dart';

import '../../../constant/ColorUtil.dart';

///手机转盘分享
class SharePhoneRoundWidget extends StatefulWidget {
  String title;
  String subTitle;

  List<PieChartSectionData> sections;

  double endAngle;

  SharePhoneRoundWidget(
      this.title, this.subTitle, this.sections, this.endAngle);

  @override
  State<StatefulWidget> createState() {
    return SharePhoneRoundWidgetState();
  }
}

class SharePhoneRoundWidgetState extends State<SharePhoneRoundWidget>
    with SingleTickerProviderStateMixin {
  final ScreenshotController screenshotController = ScreenshotController();

  final PhoneLogic logic = Get.put(PhoneLogic());
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 14.w,
      left: 17.w,
      right: 17.w,
      bottom: 71.w,
      child: Stack(
        children: [
          GestureDetector(onTap: () {
            logic.backPress();
          },child: Container(color: ColorUtil.color_dialog_bg,),),
          AnimatedPositioned(
            left: 0,
            right: 0,
            duration: const Duration(milliseconds: 300),
            bottom: 0,
            child: Stack(
              children: [
                Image.asset(
                    width: 250.w,
                    height: 155.w,
                    fit: BoxFit.fill,
                    assetPath("share_bottom_group_bg.webp")),

                Positioned(
                    left: 20.w,
                    right: 20.w,
                    bottom: 8.w,
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                          _shareCertificate(context, 3);
                        })
                      ],
                    ))
              ],
            ),
          ),
          Positioned(
              right: 4.w,
              bottom: 100.w,
              child: GestureDetector(
                  onTap: () {
                    logic.backPress();
                  },
                  child: Container(
                    padding: EdgeInsets.all(5.w),
                    child: Image.asset(
                        width: 16.w,
                        height: 16.w,
                        fit: BoxFit.fill,
                        assetPath("phone_dialog_close.webp")),
                  ))),
          Center(
            child: Container(
              margin: EdgeInsets.only(bottom: 100.w),
              child: Screenshot(
                  controller: screenshotController,
                  child: SizedBox(
                      width: 212.w,
                      height: 283.w,
                      child: Stack(
                        alignment: Alignment.topCenter,
                        fit: StackFit.expand,
                        children: [
                          Positioned(
                              left: 0,
                              right: 0,
                              top: 0,
                              bottom: 0,
                              child: Image.asset(
                                assetPath("phone_round_share_bg.webp"),
                                fit: BoxFit.fill,
                              )),
                          Positioned(
                            bottom: 9.w,
                            child: Image.asset(
                                fit: BoxFit.fitWidth,
                                width: 133.w,
                                height: 88.w,
                                assetPath("phone_round_icon2.webp")),
                          ),
                          Positioned(
                            top: 9.w,
                            child: Image.asset(
                                fit: BoxFit.fill,
                                width: 100.w,
                                height: 28.w,
                                assetPath("phone_round_share_title.webp")),
                          ),

                          Positioned(
                            top: 37.w,
                            child: Container(
                              height: 13.w,
                              alignment: Alignment.center,
                              padding: EdgeInsets.only(left: 10.w, right: 10.w),
                              constraints: BoxConstraints(minWidth: 90.w),
                              decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                colors: [
                                  Color(0x00ffffff),
                                  Colors.white,
                                  Colors.white,
                                  Color(0x00ffffff),
                                ],
                                stops: [0.0, 0.3, 0.8, 1.0],
                              )),
                              child: Text(
                                widget.title,
                                style: TextStyle(
                                    fontSize: 5.sp,
                                    height: 1,
                                    color: const Color(0xff814C43),
                                    fontWeight: FontWeight.w700,
                                    fontFamily: FontFamily.jcytFont),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 33.w,
                            left: 60.w,
                            right: 60.w,
                            child: Text(
                              textAlign: TextAlign.center,
                              widget.subTitle,
                              style: TextStyle(
                                  fontSize: 7.sp,
                                  color: const Color(0xff903B46),
                                  fontWeight: FontWeight.w700,
                                  fontFamily: FontFamily.jnbbhFont),
                            ),
                          ),
                          Positioned(
                            top: 73.w,
                            child: Image.asset(
                                fit: BoxFit.fill,
                                width: 159.w,
                                height: 159.w,
                                assetPath("phone_round_icon1.webp")),
                          ),
                          Positioned(
                            top: 85.w,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Transform.rotate(
                                  angle: widget.endAngle.radians,
                                  child: Stack(
                                    children: [
                                      SizedBox(
                                        width: 132.w,
                                        height: 132.w,
                                        child: widget.sections.isNotEmpty
                                            ? CustomPieChart(
                                                sections: widget.sections,
                                                radius: 66.w,
                                              )
                                            : const SizedBox(),
                                      ),
                                      Image.asset(
                                          fit: BoxFit.fill,
                                          width: 132.w,
                                          height: 132.w,
                                          assetPath("phone_round_circle.webp"))
                                    ],
                                  ),
                                ),
                                GestureDetector(
                                  child: Image.asset(
                                    fit: BoxFit.fill,
                                    assetPath("phone_round_icon_go.webp"),
                                    width: 36.w,
                                    height: 44.w,
                                  ),
                                )
                              ],
                            ),
                          ),
                          Positioned(
                            top: 55.w,
                            child: Image.asset(
                                fit: BoxFit.fitWidth,
                                width: 64.w,
                                assetPath("phone_round_iconcat_2.webp")),
                          ),
                        ],
                      ))),
            ),
          ),
        ],
      ),
    );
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
          //将图片数据保存到本地文件夹，不用放到相册里边
          final path = await SaveToAlbum.saveImageToPrivateDir(data);

          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToWx(File(path!));
          }
          break;
        }
      case 1:
        {
          final path = await SaveToAlbum.saveImageToPrivateDir(data);

          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToQQ(File(path!));
          }

          break;
        }
      case 2:
        {
          SaveToAlbum.onSaveScreenshot(context, data);
          break;
        }

      case 3:
        {
          final path = await SaveToAlbum.saveImageToPrivateDir(data);
          if (path == null) {
            MyToastUtil.showFormalToast("消息发送失败啦");
            return;
          }

          RCIMIWImageMessage? message = await App.engine?.createImageMessage(
            RCIMIWConversationType.private,
            globalStoreData.mUserInfoState.rxUser.value?.other_user?.code ?? "",
            null,
            path,
          );

          if (message == null) {
            MyToastUtil.showFormalToast("消息发送失败啦");
            return;
          }
          await App.engine?.sendMediaMessage(message,
              listener: RCIMIWSendMediaMessageListener(
                  onMediaMessageSaved: (msg) {},
                  onMediaMessageSending: (msg, pro) {},
                  onSendingMediaMessageCanceled: (msg) {},
                  onMediaMessageSent: (int? code, RCIMIWMediaMessage? message) {
                    if (code == 0) {
                      MyToastUtil.showFormalToast("发送哔哔消息成功！");
                    }else{
                      MyToastUtil.showFormalToast("发送哔哔消息失败！");
                    }
                  }));
        }
    }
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
              width: 30.w,
              height: 30.w,
              fit: BoxFit.fill,
            ),
            Text(
              title,
              style: TextStyle(
                  decoration: TextDecoration.none,
                  fontSize: 7.sp,
                  color: ColorUtil.color_54342F),
            ),
          ]),
    );
  }
}
