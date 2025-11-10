import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/main.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/view/main/main/sign/share_main_pull_down_dialog.dart';

import '../../../constant/ColorUtil.dart';
import '../../../utils/utils.dart';
import '../../informationModify/information_modify_logic.dart';
import '../../informationModify/information_modify_view.dart';

///首页签约下拉弹窗
class MainSignPullDownWidget extends StatefulWidget {
  MainSignPullDownWidget({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return SigmPullDownState();
  }
}

class SigmPullDownState extends State<MainSignPullDownWidget> {
  final UserManager userManager = Get.find<UserManager>();
  var signTime = "";
  var topOffset = -684.0;

  @override
  void initState() {
    super.initState();

    // 领证信息
    String startTime = userManager.user?.mika?.start_time ?? '';
    if (startTime != '') {
      signTime = Jiffy.parse(startTime.substring(0, 10))
          .format(pattern: '领证日期: yyyy年M月d日');
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() => topOffset = 0); // 在布局完成后触发动画
    });
  }

// 保持原有的返回处理逻辑
  Future<void> _handleBackPressed() async {
    setState(() => topOffset = -684.0); // 触发关闭动画
    await Future.delayed(const Duration(milliseconds: 300)); // 等待动画完成
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false, // 禁用直接返回
        onPopInvokedWithResult: (didPop, re) async {
          print("弹出${didPop}");
          if (!didPop) {
            await _handleBackPressed(); // 触发自定义返回逻辑
          }
        },
        child: Material(
          type: MaterialType.transparency,
          child: Stack(
            fit: StackFit.expand,
            children: [
              GestureDetector(
                onTap: () => _handleBackPressed(),
                child: Container(
                  color: Colors.transparent,
                ),
              ),
              AnimatedPositioned(
                  curve: Curves.easeInCubic,
                  top: topOffset,
                  duration: const Duration(milliseconds: 300),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Stack(
                        children: [
                          Image.asset(
                            assetPath("main_pull_down_bg.png"),
                            fit: BoxFit.fill,
                            width: 375.w,
                            height: 684.w,
                          ),
                          Positioned(
                              top: 56.w,
                              left: 36.w,
                              right: 36.w,
                              child: _buildContent()),
                          Positioned(
                              top: 61.w,
                              right: 35.w,
                              child: GestureDetector(
                                onTap: () {
                                  showDialog(
                                          barrierDismissible: true,
                                          context: context,
                                          builder: (c) =>
                                              InformationModifyPage(),
                                          useSafeArea: false)
                                      .then((value) {
                                    Get.delete<InformationModifyLogic>();
                                  });
                                },
                                child: Image.asset(
                                    assetPath("main_pull_down_edit.png")),
                              )),
                          Positioned(
                              top: 61.w,
                              left: 35.w,
                              child: GestureDetector(
                                onTap: () async {
                                  await _handleBackPressed(); // 触发自定义返回逻辑
                                },
                                child: Image.asset(
                                    assetPath("main_pull_down_close.png")),
                              ))
                        ],
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 75.w),
                        child: Image.asset(assetPath("main_top_img.png")),
                      ),
                    ],
                  )),
              Positioned(
                bottom: 29,
                right: 19,
                child: AnimatedOpacity(
                  opacity: topOffset == -684.0 ? 0 : 1,
                  duration: const Duration(milliseconds: 300),
                  child: GestureDetector(
                    onTap: () => _shareCertificate(),
                    child: Image.asset(assetPath("share_sign.png")),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  _buildContent() {
    return IntrinsicHeight(
      child: Obx(() => Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            spacing: 7.w,
            children: [
              Container(
                width: 303.w,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.fill,
                        image:
                            AssetImage(assetPath("main_pull_down_card1.png")))),
                height: 249.w,
                child: Stack(
                  alignment: Alignment.topLeft,
                  children: [
                    Align(
                      alignment: Alignment.topCenter,
                      child: Container(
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
                          ),
                        ],
                      ),
                    ),

                    ///我的vip标识
                    if (globalStoreData.mProperty.value?.isVip() == true)
                      Positioned(
                          top: 80.w,
                          left: 45.w,
                          child: Image.asset(
                              width: 25.w,
                              height: 25.w,
                              fit: BoxFit.fill,
                              assetPath("vip_crown_img.webp"))),
                    Positioned(
                      right: 51.w,
                      top: 92.w,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(11.w),
                            child: CachedNetworkImage(
                              imageUrl:
                                  userManager.rxUser.value?.other_user?.head ??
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
                    if (globalStoreData.mProperty.value?.isOtherVip() == true)
                      Positioned(
                          top: 80.w,
                          left: 186.w,
                          child: Image.asset(
                              width: 25.w,
                              height: 25.w,
                              fit: BoxFit.fill,
                              assetPath("vip_crown_img.webp"))),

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
                              "姓名：",
                              (userManager.rxUser.value?.name ?? "").isEmpty
                                  ? '未知'
                                  : (userManager.rxUser.value?.name ?? "")),
                          _buildInfoItem(
                              "年龄：",
                              (userManager.rxUser.value?.age ?? 0) == 0
                                  ? "未知"
                                  : "${(userManager.rxUser.value?.age ?? 0)}岁"),
                          _buildInfoItem(
                              "星座：",
                              (userManager.rxUser.value?.constellation ?? "")
                                      .isEmpty
                                  ? "未知"
                                  : (userManager.rxUser.value?.constellation ??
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
                                    ? "未知"
                                    : "${userManager.rxUser.value?.other_user?.age ?? 0}岁"),
                            _buildInfoItem(
                                "星座：",
                                (userManager.rxUser.value?.other_user
                                                ?.constellation ??
                                            "")
                                        .isEmpty
                                    ? "未知"
                                    : (userManager.rxUser.value?.other_user
                                            ?.constellation ??
                                        "")),
                          ],
                        ))
                  ],
                ),
              ),
              Container(
                width: 303.w,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.fill,
                        image:
                            AssetImage(assetPath("main_pull_down_card2.png")))),
                height: 343.w,
                child: Stack(
                  children: [
                    Positioned(
                        left: 31.w,
                        bottom: 31.w,
                        child: Text(
                          "${userManager.rxUser.value?.mika?.getHatchDate ?? ''}",
                          style: const TextStyle(
                              fontSize: 11,
                              fontFamily: FontFamily.jcytFont,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff7C565B)),
                        ))
                  ],
                ),
              ),
            ],
          )),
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

  _shareCertificate() async {
    Get.dialog(ShareMainPullDownDialog(),
        barrierDismissible: true,
        useSafeArea: false,
        barrierColor: ColorUtil.color_dialog_bg,
        transitionDuration: const Duration(milliseconds: 300));
  }
}
