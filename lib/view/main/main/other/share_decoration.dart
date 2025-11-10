import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/main.dart';
import 'package:mika/utils/save_to_album.dart';
import 'package:mika/utils/share_util.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/main/plan/widgets.dart';
import 'package:mika/view/main/room.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';

import '../../../../../constant/ColorUtil.dart';
import '../../../../../core/utils/my_toast_util.dart';
import '../../../../../utils/Analytics.dart';

shareDecorationDialog() {
  Get.dialog(
      useSafeArea: false,
      Dialog(
        insetPadding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        child: ShareDecorationDialog(),
      ));
}

/// 首页装修分享弹窗
class ShareDecorationDialog extends StatefulWidget {
  ShareDecorationDialog({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _ShareDecorationDialogState();
  }
}

class _ShareDecorationDialogState extends State<ShareDecorationDialog>
    with SingleTickerProviderStateMixin {
  /// ViewPager需要的控制器和所需截图控制器列表
  late PageController pageController;

  /// ViewPager当前页码
  var currentPage = 0;

  final ScreenshotController screenshotController = ScreenshotController();

  /// 截图类型 0：长图 1：ViewPager
  var screenshotType = 1;

  var statusBarHeight = 0.0;
  late List<Room> mDecoration;
  late Furniture mikaRole;

  ///mika的真实房间
  int mikaRealRoom = 1;
  List<ScreenshotController> pageScreenshotControllers = [];

  @override
  void initState() {
    super.initState();
    ssReportSSEEvent("share_im", parameters: {
      "entrance": "Mika你演我猜阅卷完成",
    });
    // 初始化ViewPager控制器和所需截图控制器
    pageController = PageController(viewportFraction: 0.9);
    final data = <Room>[];
    for (int i = 0;
        i < globalStoreData.mUserInfoState.mDecorationData.length;
        i++) {
      final room = Room.fromJson(jsonDecode(
          jsonEncode(globalStoreData.mUserInfoState.mDecorationData[i])));
      data.add(room);
      final mika = room.roles.firstWhereOrNull((role) => role.type == "100");
      if (mika != null) {
        mikaRole = mika;
        mikaRealRoom = i;
      }
    }
    mDecoration = data;
    _resetMika();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 在此处安全访问 MediaQuery
    setState(() {
      statusBarHeight = MediaQuery.of(context).padding.top;
    });
  }

  _toggleType() {
    setState(() {
      if (screenshotType == 0) {
        screenshotType = 1;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          pageController.jumpToPage(currentPage);
        });
      } else {
        screenshotType = 0;
      }
    });

    _resetMika();
  }

  ///长图只有首页对应的房间有mika，分房间需要每个房间都有mika
  void _resetMika() {
    if (screenshotType == 0) {
      //长图
      for (int i = 0; i < mDecoration.length; i++) {
        final room = mDecoration[i];
        if (i != mikaRealRoom) {
          room.roles.removeWhere((role) => role.type == "100");
        }
      }
    } else {
      for (int i = 0; i < mDecoration.length; i++) {
        final room = mDecoration[i];
        final mika = room.roles.firstWhereOrNull((role) => role.type == "100");
        if (mika == null) {
          room.roles.add(mikaRole);
        }
      }
    }
    setState(() {
      mDecoration = mDecoration;
    });
  }

  @override
  void dispose() {
    super.dispose();
    pageController.dispose();
  }

  _getPageScreenshotController(int page) {
    if (pageScreenshotControllers.length > page) {
      return pageScreenshotControllers[page];
    }
    final controller = ScreenshotController();
    pageScreenshotControllers.add(controller);
    return controller;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        Get.back();
      },
      child: Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              // 固定顶部栏
              Container(
                margin: EdgeInsets.only(
                    left: 24, right: 24, top: 5 + statusBarHeight),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      screenshotType == 0
                          ? '全部房间预览'
                          : (mDecoration.length <= 2)
                              ? "分房间预览"
                              : '分房间预览（${currentPage + 1}/${(mDecoration.length - 1)}）',
                      style: TextStyle(fontSize: 12.sp, color: Colors.white),
                    ),
                    GestureDetector(
                      child: Container(
                        height: 28.h,
                        constraints: BoxConstraints(minWidth: 73.w),
                        padding:
                            EdgeInsets.only(left: 5.w, right: 5.w, bottom: 3.w),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/images/painting_share_btn.png'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          screenshotType == 0 ? '切换单房间' : '切换全部房间',
                          style: TextStyle(
                              fontSize: 11.sp,
                              color: ColorUtil.color_7C565B,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                      onTap: () {
                        _toggleType();
                      },
                    )
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              Expanded(
                  child: GestureDetector(
                onTap: () {},
                child: Container(
                  child: screenshotType == 0
                      ? buildLongImageLayout()
                      : buildViewPagerLayout(),
                ),
              )),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.only(left: 24, right: 24, bottom: 12),
                width: double.infinity,
                height: 218.w,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image:
                        AssetImage('assets/images/share_bottom_group_bg.webp'),
                    fit: BoxFit.fill,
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
                            screenshotType == 0 ? _save(0) : _saveViewPager(0);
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
                            screenshotType == 0 ? _save(1) : _saveViewPager(1);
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
                            screenshotType == 0 ? _save(2) : _saveViewPager(2);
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
                            screenshotType == 0 ? _save(3) : _saveViewPager(3);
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
                            screenshotType == 0 ? _save(4) : _saveViewPager(4);
                          },
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          Positioned(
              right: 0,
              bottom: 111.w,
              child: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  child: Image.asset(
                      width: 27.w,
                      height: 27.w,
                      fit: BoxFit.fill,
                      assetPath("phone_dialog_close.webp")),
                ),
              ))
        ],
      ),
    );
  }

  /// 截图回
  /// clickType（点击类型）：0保存到本地、1分享到QQ、2分享到微信
  _save(int clickType) {
    screenshotController
        .capture(delay: const Duration(milliseconds: 50))
        .then((capturedImage) async {
      if (capturedImage == null) {
        MyToastUtil.showFormalToast("图片生成似乎出错拉，再试试呢");
        return;
      }
      final tempDir = await getTemporaryDirectory();
      final file = File(
          '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(capturedImage);
      switch (clickType) {
        case 0:
          // 微信
          _reportShareClick("微信");
          ShareUtil.ShareImageToWx(file);
          break;
        case 1: // 朋友圈
          _reportShareClick("朋友圈");
          ShareUtil.ShareImageToWxFriends(file);
          break;
        case 2:
          // QQ
          _reportShareClick("qq");
          ShareUtil.ShareImageToQQ(file);
          break;
        case 3:
          _reportShareClick("qq");
          ShareUtil.ShareImageToQZone(file);
          break;
        case 4:
          SaveToAlbum.onSaveScreenshot(Get.context!, capturedImage);
          _reportShareClick("保存");
          break;
      }
    }).catchError((onError) {
      MyToastUtil.showFormalToast(onError);
    });
  }

  _reportShareClick(String type) {
    // ssReportSSEEvent("share_ck",
    //     parameters: {"entrance": "你演我猜阅卷完成", "name": type});
  }

  /// 长图预览布局
  Widget buildLongImageLayout() {
    return SingleChildScrollView(
      padding: EdgeInsets.only(left: 16.w, right: 16.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(35),
            child: Screenshot(
              controller: screenshotController,
              child: ListView.builder(
                  itemCount:
                      globalStoreData.mUserInfoState.mDecorationData.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  reverse: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final room =
                        globalStoreData.mUserInfoState.mDecorationData[index];
                    return AspectRatio(
                      aspectRatio: room.width / room.height,
                      child: RoomPreviewWidget(room),
                    );
                  }),
            ),
          ),
          SizedBox(
            height: 218.w,
          )
        ],
      ),
    );
  }

  /// ViewPager预览布局
  Widget buildViewPagerLayout() {
    return Container(
      margin: EdgeInsets.only(bottom: 218.w),
      alignment: Alignment.center,
      child: SizedBox(
        width: 330.w,
        height: 422.w,
        child: PageView.builder(
          clipBehavior: Clip.none,
          itemCount: mDecoration.length - 1,
          itemBuilder: (context, index) {
            return _buildPages(index);
          },
          controller: pageController,
          onPageChanged: (index) {
            setState(() {
              currentPage = index;
            });
          },
        ),
      ),
    );
  }

  /// 构建ViewPager所有页面
  Widget _buildPages(int index) {
    final room = mDecoration[index + 1];
    final double scale = (currentPage == index) ? 1.0 : 0.9;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
      transform: Matrix4.identity().scaled(scale),
      margin: EdgeInsets.symmetric(horizontal: 0.w, vertical: 0.w),
      // 页面间距
      transformAlignment: Alignment.center,
      child: ClipRRect(
          borderRadius: BorderRadius.circular(35),
          child: Screenshot(
            controller: _getPageScreenshotController(index),
            child: Stack(
              children: [
                RoomPreviewWidget(room),
              ],
            ),
          )),
    );
  }

  /// 截图
  /// clickType（点击类型）：0保存到本地、1分享到QQ、2分享到微信
  _saveViewPager(int clickType) async {
    // 1. 存储当前页面
    final currentPage = pageController.page?.round() ?? 0;
    // 4. 初始化截图的图片列表
    List<Uint8List> pageImages = [];

    final imageBytes = await pageScreenshotControllers[currentPage].capture();
    if (imageBytes != null) {
      pageImages.add(imageBytes);
    }
    if (pageImages.isNotEmpty != true) {
      MyToastUtil.showFormalToast("获取截图失败");
      return;
    }
    final tempDir = await getTemporaryDirectory();
    final file = File(
        '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
    await file.writeAsBytes(pageImages.first);

    switch (clickType) {
      case 0:
        // 微信
        _reportShareClick("微信");
        ShareUtil.ShareImageToWx(file);
        break;
      case 1: // 朋友圈
        _reportShareClick("朋友圈");
        ShareUtil.ShareImageToWxFriends(file);
        break;
      case 2:
        // QQ
        _reportShareClick("qq");
        ShareUtil.ShareImageToQQ(file);
        break;
      case 3:
        _reportShareClick("qq");
        ShareUtil.ShareImageToQZone(file);
        break;
      case 4:
        // 本地
        _reportShareClick("保存");
        for (var i = 0; i < pageImages.length; i++) {
          SaveToAlbum.onSaveScreenshot(Get.context!, pageImages[i]);
        }
        break;
    }
  }
}
