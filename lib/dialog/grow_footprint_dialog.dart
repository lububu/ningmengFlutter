import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';

import '../bean/mika_footstep_bean.dart';
import '../constant/ColorUtil.dart';
import '../net/api.dart';
import '../user/user_center.dart';
import '../utils/Analytics.dart';
import '../utils/report_utils.dart';
import '../utils/save_to_album.dart';
import '../utils/share_util.dart';
import '../view/main/main/logic.dart';
import 'grow_footprint_share_dialog.dart';

showGrowFootprintDialog(
  MikaFootstepItems mikaFootstepItems, {
  Function(String? msg)? endAction,
  String content = "",
  String? source,
}) {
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
                      child: GrowFootprintDialog(
                        content: content,
                        mikaFootstepItems: mikaFootstepItems,
                      ))
                ],
              ),
            ),
          ),
        );
      }).then((v) {
    if ((mikaFootstepItems.id ?? 0) > 0) {
      Api.post((client) {
        return client.finishFootstep(mikaFootstepItems.id!);
      }).then((result) async {
        Get.find<UserManager>().calculateUnRedStoryAndFootstepNum("footstep");
        final awards = result?.awards;
        if (awards?.isNotEmpty == true) {
          if ("sign" == source) {
            ///签约成功奖励
          } else if ("hatch" == source) {
            ///破蛋成功奖励
            awards!.last.action = "showUnLockAllToast";
          } else if ("start_level" == source) {
            ///孵化成功奖励
            awards!.last.action = "showBabyEnd";
          } else if ("level_up" == source) {
            ///升级成功奖励
            awards!.last.action = "showBabyEnd";
          }
          awards!.forEach((item) {
            item.priority = 12;
          });
          Get.find<MainPageLogic>().popHandler.addAwards(awards!);
          final fishAwards =
              awards!.firstWhereOrNull((item) => item.type == "fish");
          reportAwardFish("成长奖励", fishAwards);
          reportAwardFurniture("成长奖励", awards);
        }
        endAction?.call(null);
      }).catchError((e) {
        endAction?.call(null);
      });
    } else {
      endAction?.call(null);
    }
  });
}

/// 成长足迹弹窗
class GrowFootprintDialog extends StatefulWidget {
  String content;
  MikaFootstepItems mikaFootstepItems;

  final ScreenshotController screenshotController = ScreenshotController();

  GrowFootprintDialog(
      {required this.content, required this.mikaFootstepItems, Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _GrowFootprintDialogState();
  }
}

class _GrowFootprintDialogState extends State<GrowFootprintDialog>
    with TickerProviderStateMixin {
  late AnimationController _lottieController;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  bool _showContent = false;
  bool _animationCompleted = false;

  @override
  void initState() {
    super.initState();

    _lottieController = AnimationController(
      vsync: this,
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          setState(() {
            _showContent = true;
            _animationCompleted = true;
          });
          _animationController.forward();
        }
      });

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _scaleAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeIn,
      ),
    );
  }

  @override
  void dispose() {
    _lottieController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  _reportShareClick(String type) {
    ssReportSSEEvent("share_ck", parameters: {
      "entrance": "成长足迹",
      "content": widget.mikaFootstepItems.name ?? "",
      "name": type
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return Opacity(
                  opacity: _opacityAnimation.value,
                  child: Transform.scale(
                    scale: _scaleAnimation.value,
                    child: child,
                  ),
                );
              },
              child: Visibility(
                visible: _showContent,
                child: Column(
                  children: [
                    Screenshot(
                      controller: widget.screenshotController,
                      child: Container(
                        width: 338.w,
                        height: 500.h,
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/gf_dialog_bg.png'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        child: Column(
                          children: [
                            Container(
                              margin: const EdgeInsets.only(top: 38),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12.w),
                                child: CachedNetworkImage(
                                  imageUrl: widget.mikaFootstepItems.img ?? "",
                                  width: 262.w,
                                  height: 170.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              alignment: Alignment.topLeft,
                              margin: const EdgeInsets.only(left: 24, top: 10),
                              child: Stack(
                                alignment: Alignment.topCenter,
                                children: [
                                  Container(
                                    width: 80.w,
                                    height: 16.h,
                                    margin: const EdgeInsets.only(top: 18),
                                    decoration: const BoxDecoration(
                                      color: ColorUtil.color_ffe2af,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(20)),
                                    ),
                                  ),
                                  Text(
                                    widget.mikaFootstepItems.name ?? "",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        fontSize: 20.sp,
                                        color: ColorUtil.color_7C565B,
                                        fontWeight: FontWeight.w700),
                                  )
                                ],
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.only(
                                  top: 10, left: 24, right: 28),
                              alignment: Alignment.topLeft,
                              height: 52.h,
                              child: Text(
                                textAlign: TextAlign.left,
                                widget.mikaFootstepItems.intro ?? "",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    color: ColorUtil.color_7C565B,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                            Container(
                              alignment: Alignment.topRight,
                              margin: const EdgeInsets.only(
                                  top: 6, left: 34, right: 28),
                              child: Text(
                                textAlign: TextAlign.right,
                                'Mika\n${widget.mikaFootstepItems.createTime?.substring(0, 10).replaceAll("-", "/") ?? ""}   ${Jiffy.parse(widget.mikaFootstepItems.createTime!.substring(0, 10)).format(pattern: "EEEE")}',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_6C6058,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Stack(
                      children: [
                        Visibility(
                          visible: widget.content != "",
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                            },
                            child: Container(
                              color: Colors.transparent,
                              width: double.infinity,
                              child: Column(
                                children: [
                                  GestureDetector(
                                    onTap: () {},
                                    child: Container(
                                      width: 166.w,
                                      height: 66.h,
                                      margin: const EdgeInsets.only(top: 26),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                              'assets/images/grow_footprint_btn.png'),
                                          fit: BoxFit.contain, // 完全填充
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        widget.content,
                                        style: TextStyle(
                                            color: ColorUtil.color_7C565B,
                                            fontSize: 20.sp,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  )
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
                            width: double.infinity,
                            margin: const EdgeInsets.only(right: 20, top: 50),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                GestureDetector(
                                  child: Image.asset(
                                    'assets/images/separate_share_img.png',
                                    width: 50.w,
                                    height: 62.h,
                                    fit: BoxFit.fill,
                                  ),
                                  onTap: () {
                                    widget.screenshotController
                                        .capture(
                                            delay: const Duration(
                                                milliseconds: 10))
                                        .then((capturedImage) async {
                                      ssReportSSEEvent("share_im", parameters: {
                                        "entrance": "成长足迹",
                                        "content":
                                            widget.mikaFootstepItems.name ?? ""
                                      });
                                      showGrowFootprintShareDialog(
                                          Get.context!, capturedImage!,
                                          (image) async {
                                        _reportShareClick("微信");
                                        // 微信
                                        final tempDir =
                                            await getTemporaryDirectory();
                                        final file = File(
                                            '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
                                        await file.writeAsBytes(image);
                                        ShareUtil.ShareImageToWx(file);
                                      }, (image) async {
                                        _reportShareClick("朋友圈");
                                        // 朋友圈
                                        final tempDir =
                                            await getTemporaryDirectory();
                                        final file = File(
                                            '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
                                        await file.writeAsBytes(image);
                                        ShareUtil.ShareImageToWxFriends(file);
                                      }, (image) async {
                                        _reportShareClick("qq");
                                        // QQ
                                        final tempDir =
                                            await getTemporaryDirectory();
                                        final file = File(
                                            '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
                                        await file.writeAsBytes(image);
                                        ShareUtil.ShareImageToQQ(file);
                                      }, (image) async {
                                        _reportShareClick("qq空间");
                                        // 空间
                                        final tempDir =
                                            await getTemporaryDirectory();
                                        final file = File(
                                            '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
                                        await file.writeAsBytes(image);
                                        ShareUtil.ShareImageToQZone(file);
                                      }, (image) async {
                                        _reportShareClick("保存");
                                        MyToastUtil.showFormalToast("保存成功辣~");
                                        // 本地
                                        SaveToAlbum.onSaveScreenshot(
                                            Get.context!, image);
                                      });
                                    }).catchError((onError) {
                                      MyToastUtil.showFormalToast(onError);
                                    });
                                  },
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Visibility(
              visible: !_animationCompleted,
              child: Lottie.asset(
                'assets/lottie/growFootprint/data.json',
                controller: _lottieController,
                // 绑定控制器
                onLoaded: (composition) {
                  _lottieController
                    ..duration = /*composition.duration*/
                        const Duration(milliseconds: 500)
                    ..forward();
                },
                width: double.infinity,
                height: 700.h,
                fit: BoxFit.contain,
              ),
            ),
          ],
        )
      ],
    );
  }
}
