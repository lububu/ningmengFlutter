import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/share_util.dart';
import 'package:screenshot/screenshot.dart';

import '../../../../utils/Analytics.dart';
import '../../../../utils/save_to_album.dart';
import '../../../../utils/utils.dart';

///分享图片弹窗
class ShareMainPullDownDialog extends StatefulWidget {
  ShareMainPullDownDialog({Key? key}) : super(key: key);

  ///图片数据

  @override
  State<StatefulWidget> createState() {
    return ShareImgDialogState();
  }
}

class ShareImgDialogState extends State<ShareMainPullDownDialog> {
  final UserManager userManager = Get.find<UserManager>();
  var signTime = "";
  var show = false;

  final ScreenshotController screenshotController = ScreenshotController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() => show = true); // 在布局完成后触发动画
    });
    ssReportSSEEvent("share_im",parameters:  {"entrance" : "下拉弹窗"});
  }

// 保持原有的返回处理逻辑
  Future<void> _handleBackPressed() async {
    setState(() => show = false); // 触发关闭动画
    await Future.delayed(const Duration(milliseconds: 300)); // 等待动画完成
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
              left: 16,
              right: 16,
              top: 0,
              bottom: 110,
              child: AnimatedScale(
                curve: Curves.easeInCubic,
                scale: show ? 1 : 0,
                duration: const Duration(milliseconds: 300),
                child: UnconstrainedBox(
                  child: Container(
                    child: _buildShareWidget(),
                    alignment: Alignment.center,
                  ),
                ),
              )),
          AnimatedPositioned(
            left: 0,
            right: 0,
            duration: const Duration(milliseconds: 300),
            bottom: !show ? -150.w : 37.w,
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildShareIcon("微信", "share_wx_icon.png", () {
                  _shareCertificate(context, 0);
                }),
                _buildShareIcon("朋友圈", "qa_share_wx_friend.png", () {
                  _shareCertificate(context, 1);
                }),
                _buildShareIcon("QQ", "share_qq_icon.png", () {
                  _shareCertificate(context, 2);
                }),
                _buildShareIcon("空间", "qa_share_qzone.png", () {
                  _shareCertificate(context, 3);
                }),
                _buildShareIcon("本地", "share_save_icon.png", () {
                  _shareCertificate(context, 4);
                })
              ],
            ),
          )
        ],
      ),
    );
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
              width: 46.w,
              height: 46.w,
              fit: BoxFit.fill,
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 12, color: Colors.white),
            ),
          ]),
    );
  }

  _shareCertificate(BuildContext context, int type) async {
    final imgBytes = await screenshotController.capture(
        delay: const Duration(milliseconds: 10));
    if (imgBytes == null) {
      MyToastUtil.showFormalToast("获取图片失败啦");
      return;
    }
    switch (type) {
      case 0:
        {
          //将图片数据保存到本地文件夹，不用放到相册里边
          ssReportSSEEvent("share_ck",parameters:  {"entrance" : "下拉弹窗", "name":"微信"});
          final path = await SaveToAlbum.saveImageToPrivateDir(imgBytes);

          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToWx(File(path!));
          }
          break;
        }
      case 1:
        {
          ssReportSSEEvent("share_ck",parameters:  {"entrance" : "下拉弹窗", "name":"朋友圈"});
          final path = await SaveToAlbum.saveImageToPrivateDir(imgBytes);

          print("分享${path}");
          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToWxFriends(File(path!));
          }

          break;
        }
      case 2:
        {
          ssReportSSEEvent("share_ck",parameters:  {"entrance" : "下拉弹窗", "name":"qq"});
          final path = await SaveToAlbum.saveImageToPrivateDir(imgBytes);

          print("分享${path}");
          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToQQ(File(path!));
          }
          break;
        }
      case 3:
        {
          ssReportSSEEvent("share_ck",parameters:  {"entrance" : "下拉弹窗", "name":"qq空间"});
          final path = await SaveToAlbum.saveImageToPrivateDir(imgBytes);

          print("分享${path}");
          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToQZone(File(path!));
          }
          break;
        }
      case 5:
        {
          ssReportSSEEvent("share_ck",parameters:  {"entrance" : "下拉弹窗", "name":"保存"});
          MyToastUtil.showFormalToast("保存成功辣~");
          SaveToAlbum.onSaveScreenshot(context, imgBytes);
          break;
        }
    }
  }

  _buildShareWidget() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32.w),
      child: Screenshot(
        controller: screenshotController,
        child: IntrinsicHeight(
          child: Container(
            width: 330.w,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
                color: Colors.white,
                image: DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage("assets/images/share_pull_down_bg.png"))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 10.w,
                ),
                Container(
                  width: 303.w,
                  height: 249.w,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage(
                      assetPath("main_pull_down_card1.png"),
                    ),
                  )),
                  child: Stack(
                    alignment: Alignment.topLeft,
                    children: [
                      Align(
                        alignment: Alignment.topCenter,
                        child: Container(
                            alignment: Alignment.topCenter,
                            margin: EdgeInsets.only(top: 29.w, left: 5.w),
                            child: const Text(
                              "Mika闺蜜证",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: FontFamily.jcytFont,
                                  color: Color(0xff7C565B)),
                            )),
                      ),
                      Positioned(
                        left: 51.w,
                        top: 92.w,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(11.w),
                              child: CachedNetworkImage(
                                imageUrl: userManager.rxUser.value?.head ?? "",
                                width: 52.w,
                                height: 52.w,
                                fit: BoxFit.fill,
                                errorWidget: (context, error, stackTrace) {
                                  return Image.asset(
                                      fit: BoxFit.fill,
                                      width: 52.w,
                                      height: 52.w,
                                      userManager.rxUser.value?.defaultHead() ??
                                          assetPath("default_head_1.webp"));
                                },
                              ),
                            ),
                            Image.asset(
                              assetPath("home_head_bg.png"),
                              width: 58.w,
                              height: 58.w,
                              fit: BoxFit.fill,
                            )
                          ],
                        ),
                      ),
                      Positioned(
                        right: 51.w,
                        top: 92.w,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(11.w),
                              child: CachedNetworkImage(
                                imageUrl: userManager
                                        .rxUser.value?.other_user?.head ??
                                    "",
                                width: 52.w,
                                height: 52.w,
                                errorWidget: (context, error, stackTrace) {
                                  return Image.asset(
                                      fit: BoxFit.fill,
                                      width: 52.w,
                                      height: 52.w,
                                      userManager.rxUser.value
                                              ?.otherDefaultHead() ??
                                          assetPath("default_head_2.webp"));
                                },
                              ),
                            ),
                            Image.asset(
                              assetPath("home_head_bg.png"),
                              width: 58.w,
                              height: 58.w,
                              fit: BoxFit.fill,
                            )
                          ],
                        ),
                      ),

                      ///竖向虚线组件
                      Positioned(
                        top: 92.w,
                        bottom: 19.w,
                        child: Container(
                          width: 1,
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: Color(0xFFF3F0F0),
                                width: 1,
                                style: BorderStyle.solid,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 162.w,
                        left: 20.w,
                        child: Column(
                          spacing: 7,
                          children: [
                            _buildInfoItem(
                                "姓名：", userManager.rxUser.value?.name ?? ""),
                            _buildInfoItem(
                                "年龄：",
                                (userManager.rxUser.value?.age ?? 0) == 0
                                    ? '未知'
                                    : "${userManager.rxUser.value?.age ?? 0}岁"),
                            _buildInfoItem(
                                "星座：",
                                (userManager.rxUser.value?.constellation ?? "")
                                        .isEmpty
                                    ? '未知'
                                    : (userManager
                                            .rxUser.value?.constellation ??
                                        "")),
                          ],
                        ),
                      ),
                      Positioned(
                          top: 162.w,
                          left: 162.w,
                          child: Column(
                            spacing: 7,
                            children: [
                              _buildInfoItem(
                                  "姓名：",
                                  userManager.rxUser.value?.other_user?.name ??
                                      ""),
                              _buildInfoItem(
                                  "年龄：",
                                  (userManager.rxUser.value?.other_user?.age ??
                                              0) ==
                                          0
                                      ? '未知'
                                      : "${userManager.rxUser.value?.other_user?.age ?? 0}岁"),
                              _buildInfoItem(
                                  "星座：",
                                  (userManager.rxUser.value?.other_user
                                                  ?.constellation ??
                                              "")
                                          .isEmpty
                                      ? '未知'
                                      : (userManager.rxUser.value?.other_user
                                              ?.constellation ??
                                          "")),
                            ],
                          ))
                    ],
                  ),
                ),
                SizedBox(
                  height: 7.w,
                ),
                Stack(
                  children: [
                    Image.asset(
                      fit: BoxFit.fill,
                      assetPath("main_pull_down_card2.png"),
                      width: 303.w,
                      height: 343.w,
                    ),
                    Positioned(
                        left: 31.w,
                        bottom: 31.w,
                        child: Text(
                          "${signTime}",
                          style: const TextStyle(
                              fontSize: 11,
                              fontFamily: FontFamily.jcytFont,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff7C565B)),
                        ))
                  ],
                ),
                SizedBox(
                  height: 10.w,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  _buildInfoItem(String title, String content) {
    return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
      Text(
        title,
        style: const TextStyle(
            fontSize: 11,
            fontFamily: FontFamily.jcytFont,
            fontWeight: FontWeight.w600,
            color: Color(0xff7C565B)),
      ),
      Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            assetPath("pull_down_info_item_bg.png"),
            width: 90,
            height: 17,
            fit: BoxFit.fill,
          ),
          Text(
            content,
            style: const TextStyle(
                fontSize: 11,
                fontFamily: FontFamily.jcytFont,
                color: Color(0xff7C565B)),
          )
        ],
      )
    ]);
  }
}
