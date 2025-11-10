import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/bean/break_off_info.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';

import '../../../core/utils/my_toast_util.dart';
import '../../../dialog/public_share_dialog.dart';
import '../../../user/user_center.dart';
import '../../../utils/Analytics.dart';
import '../../../utils/save_to_album.dart';
import '../../../utils/share_util.dart';
import '../../../utils/utils.dart';

Future showLogoutDialog(BreakOffInfo breakOffInfo, {bool isMe = false}) {
  return Get.dialog(MineReleaseLogoutDlalog(breakOffInfo, isMe),
      barrierDismissible: true);
  // return showDialog(
  //     context: Get.context!,
  //     barrierDismissible: true,
  //     builder: (_) {
  //       return Material(
  //         type: MaterialType.transparency,
  //         child: Center(
  //           child: SingleChildScrollView(
  //             child: Column(
  //               children: <Widget>[
  //                 PopScope(
  //                     canPop: false,
  //                     child: )
  //               ],
  //             ),
  //           ),
  //         ),
  //       );
  //     });
}

/// 绝交证
class MineReleaseLogoutDlalog extends StatefulWidget {
  BreakOffInfo breakOffInfo;
  bool isMe = true;

  MineReleaseLogoutDlalog(this.breakOffInfo, this.isMe, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _MineReleaseLogoutDlalogState();
  }
}

class _MineReleaseLogoutDlalogState extends State<MineReleaseLogoutDlalog> {
  final ScreenshotController screenshotController = ScreenshotController();

  UserManager userCenter = Get.find<UserManager>();
  String startTime = "";
  String endTime = "";

  @override
  void initState() {
    super.initState();
    setState(() {
      startTime = (widget.breakOffInfo.mika.start_time?.substring(0, 10))
              ?.replaceAll("-", ".") ??
          "";
      endTime = (widget.breakOffInfo.mika.last_day?.substring(0, 10))
              ?.replaceAll("-", ".") ??
          "";
      if (endTime.isNotEmpty != true) {
        endTime = Jiffy.now().format(pattern: "yyyy.MM.dd");
      }
    });
  }

  _reportShareClick(String type) {
    ssReportSSEEvent("share_ck", parameters: {"entrance": "绝交证", "name": type});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 0,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (!widget.isMe)
          Text(
            "Ta已与你解除匹配",
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.w700,
              fontFamily: FontFamily.jcytFont,
              color: Colors.white,
            ),
          ),
        if (!widget.isMe)
          Text(
            "你们所有的记录都被抹去了",
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              fontFamily: FontFamily.jcytFont,
              color: Colors.white,
            ),
          ),
        SizedBox(
          height: 15.w,
        ),
        Screenshot(
          controller: screenshotController,
          child: Container(
            width: 342.w,
            height: 456.w,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/separate_bg.webp'),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 102.w,
                ),
                Row(
                  spacing: 12.w,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 70.w,
                      height: 1,
                      color: const Color(0xffB2928E),
                    ),
                    Text(
                      '永久有效',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: const Color(0xffB2928E),
                        decoration: TextDecoration.none,
                      ),
                    ),
                    Container(
                      width: 70.w,
                      height: 1,
                      color: const Color(0xffB2928E),
                    ),
                  ],
                ),
                Container(
                  margin: EdgeInsets.only(top: 26.w, left: 26, right: 26),
                  child: Row(
                    children: [
                      Container(
                        width: 78.w,
                        height: 78.w,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image:
                                AssetImage('assets/images/home_head_bg1.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        padding: const EdgeInsets.all(4),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.w),
                          child: Image.network(
                            widget.breakOffInfo?.user?.head ?? '',
                            width: 78.w,
                            height: 78.w,
                            fit: BoxFit.cover,
                            errorBuilder: (ctx, error, ss) {
                              return Image.asset(
                                userCenter.user?.defaultHead() ??
                                    assetPath("default_head_1.webp"),
                                width: 78.w,
                                height: 78.w,
                                fit: BoxFit.cover,
                              );
                            },
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 8.w,
                      ),
                      Column(
                        children: [
                          item(
                            '姓名',
                            widget.breakOffInfo?.user?.name ?? '',
                          ),
                          SizedBox(
                            height: 10.w,
                          ),
                          item(
                            '年龄',
                            (widget.breakOffInfo?.user?.age ?? 0) == 0
                                ? "未知"
                                : '${widget.breakOffInfo?.user?.age}岁',
                          ),
                          SizedBox(
                            height: 10.w,
                          ),
                          item(
                            '星座',
                            (widget.breakOffInfo?.user?.constellation ?? '')
                                    .isEmpty
                                ? "未知"
                                : (widget.breakOffInfo?.user?.constellation ??
                                    ''),
                          )
                        ],
                      )
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 54.w, left: 26, right: 26),
                  child: Row(
                    children: [
                      Container(
                        width: 78.w,
                        height: 78.w,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image:
                                AssetImage('assets/images/home_head_bg1.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        padding: const EdgeInsets.all(4),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.w),
                          child: Image.network(
                            widget.breakOffInfo?.otherUser?.head ?? '',
                            width: 78.w,
                            height: 78.w,
                            fit: BoxFit.cover,
                            errorBuilder: (ctx, error, ss) {
                              return Image.asset(
                                userCenter.user?.otherDefaultHead() ??
                                    assetPath("default_head_2.webp"),
                                width: 78.w,
                                height: 78.w,
                                fit: BoxFit.cover,
                              );
                            },
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 8.w,
                      ),
                      Column(
                        children: [
                          item(
                              '姓名', widget.breakOffInfo?.otherUser?.name ?? ''),
                          SizedBox(
                            height: 10.w,
                          ),
                          item(
                              '年龄',
                              (widget.breakOffInfo?.otherUser?.age ?? 0) ==
                                      0
                                  ? '未知'
                                  : '${widget.breakOffInfo?.otherUser?.age}岁'),
                          SizedBox(
                            height: 10.w,
                          ),
                          item(
                              '星座',
                              (widget.breakOffInfo?.otherUser?.constellation ??
                                          '')
                                      .isEmpty
                                  ? '未知'
                                  : (widget.breakOffInfo?.otherUser
                                          ?.constellation ??
                                      ''))
                        ],
                      )
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 25.w),
                  child: Text(
                    '领证时间：${startTime}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: ColorUtil.color_B2928E,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 5.w),
                  child: Text(
                    '绝交时间：${endTime}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: ColorUtil.color_B2928E,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          width: double.infinity,
          height: 54.w,
          margin: EdgeInsets.only(top: 25.w, left: 38, right: 38),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30.w), // 圆角
            image: const DecorationImage(
              image: AssetImage('assets/images/jc_yes.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text(
              "回到首页",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: ColorUtil.color_7D565B,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 2.w,
        ),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                child: Container(
                  height: 62.w,
                  color: Colors.transparent,
                ),
                onTap: () {
                  // Get.back();
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              child: GestureDetector(
                child: Image.asset(
                  'assets/images/separate_share_img.png',
                  width: 50.w,
                  height: 62.w,
                  fit: BoxFit.fill,
                ),
                onTap: () {
                  ssReportSSEEvent("share_im", parameters: {"entrance": "绝交证"});
                  Future.delayed(const Duration(milliseconds: 2000), () {
                    screenshotController
                        .capture(delay: const Duration(milliseconds: 10))
                        .then((capturedImage) async {
                      showPublicShareDialog(Get.context!, capturedImage!,
                          (image) async {
                        _reportShareClick("微信");
                        // 微信
                        final tempDir = await getTemporaryDirectory();
                        final file = File(
                            '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
                        await file.writeAsBytes(image);
                        ShareUtil.ShareImageToWx(file);
                      }, (image) async {
                        _reportShareClick("朋友圈");
                        // 朋友圈
                        final tempDir = await getTemporaryDirectory();
                        final file = File(
                            '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
                        await file.writeAsBytes(image);
                        ShareUtil.ShareImageToWxFriends(file);
                      }, (image) async {
                        _reportShareClick("qq");
                        // QQ
                        final tempDir = await getTemporaryDirectory();
                        final file = File(
                            '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
                        await file.writeAsBytes(image);
                        ShareUtil.ShareImageToQQ(file);
                      }, (image) async {
                        _reportShareClick("qq空间");
                        // 空间
                        final tempDir = await getTemporaryDirectory();
                        final file = File(
                            '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
                        await file.writeAsBytes(image);
                        ShareUtil.ShareImageToQZone(file);
                      }, (image) async {
                        _reportShareClick("保存");
                        MyToastUtil.showFormalToast("保存成功辣~");
                        // 本地
                        SaveToAlbum.onSaveScreenshot(Get.context!, image);
                      });
                    }).catchError((onError) {
                      print(onError.toString());
                      MyToastUtil.showFormalToast(onError.toString());
                    });
                  });
                }.myThrottle(milliseconds: 3000),
              ),
            )
          ],
        )
      ],
    );
  }

  Widget item(String title, String value) {
    return Row(
      children: [
        Image.asset(
          'assets/images/separate_xin_img.png',
          width: 20.w,
          height: 14.w,
          fit: BoxFit.cover,
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w900,
            color: ColorUtil.color_7D565B,
            decoration: TextDecoration.none,
            fontFamily: 'jcytFont',
          ),
        ),
        SizedBox(
          width: 12.w,
        ),
        Container(
          width: 134.w,
          height: 20.w,
          color: ColorUtil.color_1054342F,
          alignment: Alignment.center,
          padding: const EdgeInsets.only(left: 8, right: 8),
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.sp,
              color: ColorUtil.color_54342F,
              decoration: TextDecoration.none,
              fontFamily: 'jcytFont',
            ),
          ),
        )
      ],
    );
  }
}
