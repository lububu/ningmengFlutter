import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/math_utils.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';
import 'package:mika/dialog/version/version_util.dart';
import 'package:mika/main.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/view/mine/mine_feedback_view.dart';
import 'package:mika/view/mine/mine_widget/MineHomeItemWidget.dart';
import 'package:plugin_ttad/plugin_ttad_platform_interface.dart';

import '../../utils/utils.dart';
import 'mine_a_logic.dart';
import 'mine_a_state.dart';

/// 个人中心首页
class MinePage extends StatelessWidget {
  MinePage({super.key});

  final MineLogic logic = Get.put(MineLogic());
  final MineState state = Get.find<MineLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // color: const Color(0xffF9F7F5),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/gird_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  Obx(() => logic.userCenter.user?.other_user != null
                      ? _guimiWidget()
                      : _noneGuimiWidget()),
                  MyAppBar(
                    context,
                    false,
                    title: '个人中心',
                    rightType: 2,
                    paddingTop: MediaQuery.of(context).padding.top,
                    bgColor: Colors.transparent,
                  ),
                ],
              ),
              Container(
                margin: const EdgeInsets.only(top: 5),
                child: Stack(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(left: 18, right: 18),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/my_bg1.webp'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        child: Column(
                          children: [
                            GestureDetector(
                              child: MineHomeitemwidget(
                                iconImgPath: 'assets/images/my_dhm.webp',
                                titleStr: '兑换码',
                                desStr: '',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.webp',
                              ),
                              onTap: () {
                                logic.exchange();
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.w,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: Obx(
                                () => MineHomeitemwidget(
                                  iconImgPath:
                                      'assets/images/mine_home_item_qq_img.webp',
                                  titleStr: '加入QQ群',
                                  desStr: state.qqCode.value,
                                  arrowImgPath:
                                      'assets/images/mine_home_item_arrow_right_img.webp',
                                ),
                              ),
                              onTap: () {
                                logic.joinQQGroup();
                                // VersionUtil.launchIosAppStore();
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.w,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: MineHomeitemwidget(
                                iconImgPath:
                                    'assets/images/mine_home_item_feedback_img.webp',
                                titleStr: '意见反馈',
                                desStr: '你的意见很重要，快来吐槽吧~',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.webp',
                              ),
                              onTap: () {
                                // AdUtil.toAdvertisementMethodChannelNew(
                                //     AdUtil.adCodeId, () {
                                //   print("广告object");
                                // }, (code, msg) {
                                //   print(code);
                                //   print(msg);
                                // });
                                Get.to(MineFeedBackPage());
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.w,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: MineHomeitemwidget(
                                iconImgPath: 'assets/images/my_hp.webp',
                                titleStr: '给我们好评',
                                desStr: '',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.webp',
                              ),
                              onTap: () {
                                if (Platform.isIOS) {
                                  VersionUtil.launchIosAppStore();
                                } else {
                                  PluginTtadPlatform.instance
                                      .launchAndroidAppStore();
                                }
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.w,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: MineHomeitemwidget(
                                iconImgPath:
                                    'assets/images/mine_home_item_aboutus_img.webp',
                                titleStr: '关于我们',
                                desStr: '',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.webp',
                              ),
                              onTap: () {
                                Get.toNamed(Routes.mineAbout);
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.w,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: MineHomeitemwidget(
                                iconImgPath:
                                    'assets/images/mine_home_item_permission_img.webp',
                                titleStr: '权限与隐私设置',
                                desStr: '',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.webp',
                              ),
                              onTap: () {
                                Get.toNamed(Routes.minePermissionPrivacy);
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.w,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: MineHomeitemwidget(
                                iconImgPath:
                                    'assets/images/mine_home_item_music_img.webp',
                                titleStr: '音乐音效',
                                desStr: '',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.webp',
                              ),
                              onTap: () {
                                Get.toNamed(Routes.mineMusic);
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.w,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: MineHomeitemwidget(
                                iconImgPath:
                                    'assets/images/mine_home_item_safety_img.webp',
                                titleStr: '账号安全',
                                desStr: '',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.webp',
                              ),
                              onTap: () {
                                Get.toNamed(Routes.mineAccountSecurityPage);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 12,
                      child: Image.asset(
                        'assets/images/pz.webp',
                        fit: BoxFit.fill,
                        width: 41.w,
                        height: 36.w,
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //没有闺蜜的widget
  Widget _noneGuimiWidget() {
    return Container(
      width: double.infinity,
      height: 220.w,
      alignment: Alignment.topCenter,
      padding: EdgeInsets.only(
          top: state.statusBarHeight.value + 44, left: 18, right: 18),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/my_bg2.webp'),
          fit: BoxFit.fill, // 完全填充
        ),
      ),
      margin: const EdgeInsets.only(bottom: 20),
      child: Container(
        margin: const EdgeInsets.only(left: 22, right: 22, top: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              child: Stack(
                children: [
                  Container(
                    width: 80.w,
                    height: 80.w,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/home_head_bg1.webp'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    padding: const EdgeInsets.all(2),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16.w),
                      child: Image.network(
                        logic.userCenter.user?.head ?? '',
                        width: 80.w,
                        height: 80.w,
                        fit: BoxFit.cover,
                        errorBuilder: (ctx, error, ss) {
                          return Image.asset(
                            assetPath("appLog.webp"),
                            width: 80.w,
                            height: 80.w,
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                    ),
                  ),
                  if (globalStoreData.mProperty.value?.isVip() == true)
                    Positioned(
                        top: 0.w,
                        left: 2.w,
                        child: Image.asset(
                            width: 25.w,
                            height: 25.w,
                            fit: BoxFit.fill,
                            assetPath("vip_crown_img.webp"))),
                ],
              ),
              onTap: () {
                Get.toNamed(Routes.mineInfo, parameters: {"infoType": "0"});
              },
            ),
            SizedBox(
              width: 20.w,
            ),
            SizedBox(
              height: 80.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/images/my_title_img.webp',
                    width: 196.w,
                    height: 36.w,
                    fit: BoxFit.cover,
                  ),
                  GestureDetector(
                    child: Container(
                        width: 98.w,
                        height: 38.w,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/my_yq.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '邀请Ta',
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_7D565B,
                              fontWeight: FontWeight.w700),
                        )),
                    onTap: () {
                      Get.back(result: 'invitation');
                    },
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //有闺蜜的widget
  Widget _guimiWidget() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: double.infinity,
          height: 230.w,
          alignment: Alignment.topCenter,
          padding: EdgeInsets.only(
              top: state.statusBarHeight.value + 44, left: 18, right: 18),
          margin: const EdgeInsets.only(bottom: 20),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/my_bg2.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: Container(
            margin:  EdgeInsets.only(left: 22.w, right: 22.w, top: 15.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  child: Stack(
                    children: [
                      Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.rotationZ(-0.2), // 45度的弧度值
                        child: Container(
                          width: 90.w,
                          height: 90.w,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image:
                                  AssetImage('assets/images/home_head_bg1.webp'),
                              fit: BoxFit.fill,
                            ),
                          ),
                          padding: const EdgeInsets.all(2),
                          margin:  EdgeInsets.all(20.w),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(18.w),
                            child: Image.network(
                              logic.userCenter.user?.head ?? '',
                              width: 90.w,
                              height: 90.w,
                              fit: BoxFit.cover,
                              errorBuilder: (ctx, error, ss) {
                                return Image.asset(
                                  logic.userCenter.user?.defaultHead() ??
                                      assetPath("default_head_1.webp"),
                                  width: 90.w,
                                  height: 90.w,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      if (globalStoreData.mProperty.value?.isVip() == true)
                        Positioned(
                            top: 21.w,
                            left: 2.w,
                            child: Transform.rotate(
                              angle: (-30.0).radians,
                              child: Image.asset(
                                  width: 25.w,
                                  height: 25.w,
                                  fit: BoxFit.fill,
                                  assetPath("vip_crown_img.webp")),
                            )),
                    ],
                  ),
                  onTap: () {
                    Get.toNamed(Routes.mineInfo, parameters: {"infoType": "0"});
                  },
                ),
                SizedBox(
                  width: 2.w,
                ),
                GestureDetector(
                  child: Stack(
                    children: [
                      Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.rotationZ(0.2), // 45度的弧度值
                        child: Container(
                          margin:  EdgeInsets.all(20.w),
                          child: Container(
                            width: 90.w,
                            height: 90.w,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    'assets/images/home_head_bg1.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            padding: const EdgeInsets.all(2),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(18.w),
                              child: Image.network(
                                logic.userCenter.user?.other_user?.head ?? '',
                                width: 90.w,
                                height: 90.w,
                                fit: BoxFit.cover,
                                errorBuilder: (ctx, error, ss) {
                                  return Image.asset(
                                    logic.userCenter.user?.otherDefaultHead() ??
                                        assetPath("default_head_2.webp"),
                                    width: 90.w,
                                    height: 90.w,
                                    fit: BoxFit.cover,
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 5.w,
                        top: 23.w,
                        child: Container(
                            width: 24.w,
                            height: 24.w,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image:
                                    AssetImage('assets/images/my_gm_img.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            padding: const EdgeInsets.all(2),
                            alignment: Alignment.center,
                            child: Text(
                              '闺',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12.sp,
                                  color: ColorUtil.color_7D565B),
                            )),
                      ),
                      if (globalStoreData.mProperty.value?.isOtherVip() == true)
                        Positioned(
                            top: 0.w,
                            left: 22.w,
                            child: Image.asset(
                                width: 25.w,
                                height: 25.w,
                                fit: BoxFit.fill,
                                assetPath("vip_crown_img.webp"))),
                    ],
                  ),
                  onTap: () {
                    Get.toNamed(Routes.mineInfo, parameters: {"infoType": "1"});
                  },
                )
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          child: Container(
            width: 100.w,
            height: 84.w,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/my_tx.webp'),
                fit: BoxFit.fill,
              ),
            ),
            child: Obx(
              () => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '在一起',
                    style: TextStyle(
                        fontSize: 10.sp, color: ColorUtil.color_7D565B),
                  ),
                  Text(
                    '${logic.userCenter.user?.mika?.getDays}',
                    style: TextStyle(
                        fontSize: 22.sp,
                        color: ColorUtil.color_7D565B,
                        fontWeight: FontWeight.w700),
                  ),
                  Text(
                    '天',
                    style: TextStyle(
                        fontSize: 10.sp, color: ColorUtil.color_7D565B),
                  )
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
