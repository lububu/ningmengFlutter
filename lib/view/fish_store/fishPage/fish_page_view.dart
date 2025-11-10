import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';

import '../../../constant/ColorUtil.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../dialog/diamond_to_fish_dialog.dart';
import '../../../dialog/public_dialog.dart';
import '../../../main.dart';
import '../../../utils/utils.dart';
import '../widget/puy_instructions_widget.dart';
import 'fish_page_logic.dart';
import 'fish_page_state.dart';

class FishPagePage extends StatelessWidget {
  FishPagePage({Key? key}) : super(key: key);

  final FishPageLogic logic = Get.put(FishPageLogic());
  final FishPageState state = Get.find<FishPageLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          controller: state.controller,
          child: Column(
            children: [
              Stack(
                alignment: Alignment.topCenter,
                children: [
                  _buildFishContributionToSpendthrift(),
                  _buildObtainToExchange(context)
                ],
              ),
              PuyInstructionsWidget(text: globalStoreData.globalConfig.value?.fishPagePuyInstructions ?? ''),
              _buildList(context)
            ],
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            alignment: Alignment.center,
            width: double.maxFinite,
            height: 112.w,
            padding: const EdgeInsets.only(top: 50),
            decoration: const BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.fill,
                    image:
                        AssetImage("assets/images/fish_store_bottom_bg.png"))),
            child: Obx(() => Text(
                  state.tipsWord.value,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontFamily: FontFamily.jcytFont,
                      fontSize: 12,
                      color: Color(0x807C565B)),
                )),
          ),
        )
      ],
    );
  }

  /// 鱼干贡献和鱼干败家
  _buildFishContributionToSpendthrift() {
    return Obx(() => Container(
          width: 344.w,
          height: 222.w,
          padding: EdgeInsets.only(top: 42.w),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/fish_page_bg1.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Column(
                children: [
                  // 鱼干贡献度
                  GestureDetector(
                    child: Container(
                      height: 65.w,
                      margin: EdgeInsets.only(
                          left: 20.w, right: 20.w, bottom: 20.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFCE9C7),
                        borderRadius: BorderRadius.circular(13.w),
                        border: Border.all(
                          color: Colors.white, // 边框颜色
                          width: 2, // 边框宽度
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 8.w,
                          ),
                          Container(
                            width: 55.w,
                            height: 52.w,
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(9.w),
                                      child: Image.network(
                                        logic.userManager.rxUser.value?.head ??
                                            "",
                                        height: 44.h,
                                        width: 44.w,
                                        errorBuilder: (ctx, error, ss) {
                                          return Image.asset(
                                            logic.userManager.user
                                                    ?.defaultHead() ??
                                                assetPath("default_head_1.png"),
                                            height: 44.h,
                                            width: 44.w,
                                            fit: BoxFit.cover,
                                          );
                                        },
                                      ),
                                    )
                                  ],
                                ),
                                Positioned(
                                  left: 0,
                                  child: Visibility(
                                    visible: globalStoreData.mProperty.value?.isVip() == true,
                                    child: Image.asset(
                                      'assets/images/vip_crown_img.webp',
                                      width: 26.w,
                                      height: 26.w,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                height: 3.w,
                              ),
                              Row(
                                children: [
                                  const Text(
                                    "鱼干贡献度",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontFamily: FontFamily.jcytFont,
                                        fontSize: 11,
                                        color: ColorUtil.color_7C565B),
                                  ),
                                  SizedBox(
                                    width: 4.w,
                                  ),
                                  Image.asset(
                                    'assets/images/my_gth.webp',
                                    width: 12.w,
                                    height: 12.w,
                                  )
                                ],
                              ),
                              Container(
                                width: 173.w,
                                height: 29.w,
                                child: Stack(
                                  alignment: Alignment.centerLeft,
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.only(left: 15),
                                      alignment: Alignment.center,
                                      width: 163.w,
                                      height: 14.w,
                                      decoration: BoxDecoration(
                                          color: const Color(0xFFEFE7D8),
                                          border:
                                              Border.all(color: Colors.white),
                                          borderRadius:
                                              BorderRadius.circular(7.w)),
                                      child: (state.totalFish.value > 0)
                                          ? ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(7.w),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Expanded(
                                                      flex:
                                                          ((state.fishRewardProgress
                                                                      .value *
                                                                  100)
                                                              .toInt()),
                                                      child: Container(
                                                        color:
                                                            Color(0xFFFFD86B),
                                                      )),
                                                  Expanded(
                                                    flex: ((100 -
                                                            state.fishRewardProgress
                                                                    .value *
                                                                100)
                                                        .toInt()),
                                                    child: Container(
                                                      color: Color(0xFFFFC4D6),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            )
                                          : SizedBox(),
                                    ),
                                    if (state.totalFish.value > 0)
                                      Transform.translate(
                                        offset: Offset(
                                            state.fishRewardProgress.value *
                                                150.w,
                                            0),
                                        child: Image.asset(
                                            width: 30.w,
                                            height: 30.w,
                                            assetPath(
                                                "fish_store_progress_icon.png")),
                                      )
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 2.w,
                              )
                            ],
                          ),
                          Container(
                            width: 55.w,
                            height: 52.w,
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(9.w),
                                        child: Image.network(
                                          logic.userManager.rxUser.value
                                                  ?.other_user?.head ??
                                              "",
                                          height: 44.h,
                                          width: 44.w,
                                          errorBuilder: (ctx, error, ss) {
                                            return Image.asset(
                                              logic.userManager.user
                                                      ?.otherDefaultHead() ??
                                                  assetPath(
                                                      "default_head_2.png"),
                                              height: 44.h,
                                              width: 44.w,
                                              fit: BoxFit.cover,
                                            );
                                          },
                                        ))
                                  ],
                                ),
                                Positioned(
                                  left: 0,
                                  child: Visibility(
                                    visible: globalStoreData.mProperty.value?.isOtherVip() == true,
                                    child: Image.asset(
                                      'assets/images/vip_crown_img.webp',
                                      width: 26.w,
                                      height: 26.w,
                                    ),
                                ))
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    onTap: () {
                      showPublicDescribeDialog(
                          Get.context!, '获取小鱼干的贡献度越高，进度条走的越近呦');
                    },
                  ),

                  // 鱼干败家度
                  GestureDetector(
                    child: Container(
                      height: 65.w,
                      margin: EdgeInsets.only(left: 20.w, right: 20.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFCE9C7),
                        borderRadius: BorderRadius.circular(13.w),
                        border: Border.all(
                          color: Colors.white, // 边框颜色
                          width: 2, // 边框宽度
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 8.w,
                          ),
                          Container(
                            width: 55.w,
                            height: 52.w,
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(9.w),
                                      child: Image.network(
                                        logic.userManager.rxUser.value?.head ??
                                            "",
                                        height: 44.h,
                                        width: 44.w,
                                        errorBuilder: (ctx, error, ss) {
                                          return Image.asset(
                                            logic.userManager.user
                                                    ?.defaultHead() ??
                                                assetPath("default_head_1.png"),
                                            height: 44.h,
                                            width: 44.w,
                                            fit: BoxFit.cover,
                                          );
                                        },
                                      ),
                                    )
                                  ],
                                ),
                                Positioned(
                                  left: 0,
                                  child: Visibility(
                                    visible: globalStoreData.mProperty.value?.isVip() == true,
                                    child: Image.asset(
                                      'assets/images/vip_crown_img.webp',
                                      width: 26.w,
                                      height: 26.w,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                height: 3.w,
                              ),
                              Row(
                                children: [
                                  const Text(
                                    "鱼干败家度",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontFamily: FontFamily.jcytFont,
                                        fontSize: 11,
                                        color: ColorUtil.color_7C565B),
                                  ),
                                  SizedBox(
                                    width: 4.w,
                                  ),
                                  Image.asset(
                                    'assets/images/my_gth.webp',
                                    width: 12.w,
                                    height: 12.w,
                                  )
                                ],
                              ),
                              Container(
                                width: 173.w,
                                height: 29.w,
                                child: Stack(
                                  alignment: Alignment.centerLeft,
                                  children: [
                                    Container(
                                      alignment: Alignment.center,
                                      width: 163.w,
                                      height: 14.w,
                                      margin: const EdgeInsets.only(left: 15),
                                      decoration: BoxDecoration(
                                          color: const Color(0xFFEFE7D8),
                                          border:
                                              Border.all(color: Colors.white),
                                          borderRadius:
                                              BorderRadius.circular(7.w)),
                                      child: (state.totalSpendFish.value > 0)
                                          ? ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(7.w),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Expanded(
                                                      flex:
                                                          ((state.fishSpendProgress
                                                                      .value *
                                                                  100)
                                                              .toInt()),
                                                      child: Container(
                                                        color:
                                                            Color(0xFFFFD86B),
                                                      )),
                                                  Expanded(
                                                    flex: ((100 -
                                                            state.fishSpendProgress
                                                                    .value *
                                                                100)
                                                        .toInt()),
                                                    child: Container(
                                                      color: Color(0xFFFFC4D6),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            )
                                          : SizedBox(),
                                    ),
                                    if (state.totalSpendFish.value > 0)
                                      Transform.translate(
                                        offset: Offset(
                                            state.fishSpendProgress.value *
                                                140.w,
                                            0),
                                        child: Image.asset(
                                            width: 30.w,
                                            height: 30.w,
                                            assetPath(
                                                "fish_store_progress_icon.png")),
                                      )
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Container(
                            width: 55.w,
                            height: 52.w,
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(9.w),
                                        child: Image.network(
                                          logic.userManager.rxUser.value
                                                  ?.other_user?.head ??
                                              "",
                                          height: 44.h,
                                          width: 44.w,
                                          errorBuilder: (ctx, error, ss) {
                                            return Image.asset(
                                              logic.userManager.user
                                                      ?.otherDefaultHead() ??
                                                  assetPath(
                                                      "default_head_2.png"),
                                              height: 44.h,
                                              width: 44.w,
                                              fit: BoxFit.cover,
                                            );
                                          },
                                        ))
                                  ],
                                ),
                                Positioned(
                                  left: 0,
                                  child: Visibility(
                                    visible: globalStoreData.mProperty.value?.isOtherVip() == true,
                                    child: Image.asset(
                                      'assets/images/vip_crown_img.webp',
                                      width: 26.w,
                                      height: 26.w,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 8.w,
                          ),
                        ],
                      ),
                    ),
                    onTap: () {
                      showPublicDescribeDialog(
                          Get.context!, '小鱼干花的越多，败家度越高，进度条走的越近呦');
                    },
                  )
                ],
              ),
              Positioned(
                top: 57.w,
                child: Image.asset(
                  'assets/images/fish_page_img1.webp',
                  width: 35.w,
                  height: 35.w,
                  fit: BoxFit.fill,
                ),
              )
            ],
          ),
        ));
  }

  /// 免费领取、小视频领取、钻石兑换
  _buildObtainToExchange(BuildContext context) {
    return Obx(() => Container(
          alignment: Alignment.topCenter,
          margin: EdgeInsets.only(top: 205.w),
          child: Container(
            width: 360.w,
            height: 502.w,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/fish_store_cart1_bg.webp'),
                fit: BoxFit.fill,
              ),
            ),
            child: Stack(
              children: [
                if (state.fishIsTake.value && state.videoIsTake.value)
                  Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      margin: const EdgeInsets.only(top: 52),
                      child: Image.asset(
                          assetPath("fish_store_all_task_finish_icon.png")),
                    ),
                  ),

                // 免费领取
                Positioned(
                  left: 12.w,
                  top: 76.w,
                  child: Image.asset(assetPath(state.fishIsTake.value
                      ? "fish_store_box_empty.png"
                      : "fish_store_box_full1.png")),
                ),
                Positioned(
                  left: 46.w,
                  top: 176.w,
                  child: GestureDetector(
                    onTap: () {
                      if (state.fishIsTake.value) {
                        return;
                      }
                      logic.takeFish();
                    },
                    child: Stack(
                      alignment: Alignment.topRight,
                      children: [
                        Container(
                          padding: EdgeInsets.only(right: 4.w),
                          child: Image.asset(assetPath(state.fishIsTake.value
                              ? "fish_store_taked_icon.png"
                              : "fish_store_take_icon1.png")),
                        ),
                        // 免费领取小红点
                        state.fishIsTake.value
                            ? Container()
                            : Image.asset(
                                assetPath("fish_page_img2.webp"),
                                width: 13.w,
                                height: 13.w,
                                fit: BoxFit.fill,
                              )
                      ],
                    ),
                  ),
                ),
                Positioned(
                    left: 60.w,
                    top: 163.w,
                    child: GestureDetector(
                      onTap: () {
                        if (state.fishIsTake.value) {
                          return;
                        }
                        logic.takeFish();
                      },
                      child: Text(
                        !state.fishIsTake.value ? '每日限购0/1次' : '每日限购1/1次',
                        style: TextStyle(
                          fontSize: 9.sp,
                          color: ColorUtil.color_AA7F32,
                        ),
                      ),
                    )),
                if (!state.fishIsTake.value)
                  Positioned(
                      left: 25.w,
                      top: 70.w,
                      child: Container(
                        width: 70.w,
                        padding: const EdgeInsets.only(bottom: 10),
                        height: 67.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage(
                                    assetPath("fish_store_count_bg.png")))),
                        child: Transform.rotate(
                          angle: -23 * (pi / 180),
                          child: Text(
                            state.fishCount.value.toString(),
                            style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontFamily: FontFamily.jcytFont,
                                fontSize: 12,
                                color: ColorUtil.color_7C565B),
                          ),
                        ),
                      )),

                // 视频领取
                Positioned(
                    right: 18.w,
                    top: 76.w,
                    child: Image.asset(assetPath(state.videoIsTake.value
                        ? "fish_store_box_empty.png"
                        : "fish_store_box_full2.png"))),
                Positioned(
                    right: 54.w,
                    top: 176.w,
                    child: GestureDetector(
                      onTap: () {
                        if (state.videoIsTake.value) {
                          return;
                        }
                        logic.takeVideo();
                      },
                      child: Image.asset(assetPath(state.videoIsTake.value
                          ? "fish_store_taked_icon.png"
                          : "fish_store_take_icon2.png")),
                    )),
                Positioned(
                    right: 70.w,
                    top: 163.w,
                    child: GestureDetector(
                      onTap: () {
                        if (state.fishIsTake.value) {
                          return;
                        }
                        logic.takeFish();
                      },
                      child: Text(
                        !state.videoIsTake.value ? '每日限购0/1次' : '每日限购1/1次',
                        style: TextStyle(
                          fontSize: 9.sp,
                          color: ColorUtil.color_AA7F32,
                        ),
                      ),
                    )),
                if (!state.videoIsTake.value)
                  Positioned(
                      left: 190.w,
                      top: 70.w,
                      child: Container(
                        width: 70.w,
                        padding: const EdgeInsets.only(bottom: 10),
                        height: 67.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage(
                                    assetPath("fish_store_count_bg.png")))),
                        child: Transform.rotate(
                          angle: -23 * (pi / 180),
                          child: Text(
                            state.videoRewardCount.value.toString(),
                            style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontFamily: FontFamily.jcytFont,
                                fontSize: 12,
                                color: ColorUtil.color_7C565B),
                          ),
                        ),
                      )),

                // 钻石兑换
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(left: 36.w, right: 36.w, top: 230.w),
                  padding: EdgeInsets.only(left: 8.w, top: 8.w),
                  child: GridView.builder(
                    shrinkWrap: true,
                    itemCount: state.diamondToFishItemList.length,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 6,
                      crossAxisSpacing: 6,
                      childAspectRatio: 0.83,
                    ),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        child: Container(
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/fish_page_exchange.webp'),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: Column(
                            children: [
                              Stack(
                                alignment: Alignment.topCenter,
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(top: 10.w),
                                    child: Image.network(
                                      state.diamondToFishItemList[index].img,
                                      width: 68.w,
                                      height: 68.w,
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    child: Text(
                                      '${state.diamondToFishItemList[index].fish}',
                                      style: TextStyle(
                                        fontSize: 10.sp,
                                        color: ColorUtil.color_7C565B,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              Container(
                                margin: EdgeInsets.only(top: 4.w),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      'assets/images/fish_store_img1.webp',
                                      width: 20.w,
                                      height: 20.w,
                                      fit: BoxFit.fill,
                                    ),
                                    SizedBox(
                                      width: 4.w,
                                    ),
                                    Text(
                                      '${state.diamondToFishItemList[index].stone}',
                                      style: TextStyle(
                                        fontSize: 11.sp,
                                        color: ColorUtil.color_7C565B,
                                      ),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        onTap: () {
                          logic.exchange(index);
                        },
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ));
  }



  /// 小鱼干流水
  _buildList(BuildContext context) {
    return Obx(() => ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.only(top: 0),
          physics: const NeverScrollableScrollPhysics(),
          children: [
            if (state.recordList.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(left: 12, right: 12),
                width: double.maxFinite,
                child: Image.asset(
                  assetPath("fish_store_list_top.png"),
                  fit: BoxFit.fill,
                ),
              ),
            _buildRealList(context),
            const SizedBox(
              height: 100,
            )
          ],
        ));
  }

  _buildRealList(BuildContext context) {
    return Obx(() => ListView.builder(
          padding: EdgeInsets.only(top: 0.w),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: state.recordList.length,
          itemBuilder: (context, index) {
            return _buildItem(context, index);
          },
        ));
  }

  _buildItem(BuildContext context, int index) {
    final item = state.recordList[index];
    final meCode = logic.userManager.user?.code;
    final head = (item.user_code == meCode)
        ? logic.userManager.user?.head ?? ""
        : logic.userManager.user?.other_user?.head ?? "";
    return Container(
        margin: const EdgeInsets.only(left: 12, right: 12),
        padding: const EdgeInsets.only(left: 18, right: 18, top: 6, bottom: 6),
        decoration: const BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                centerSlice: Rect.fromLTRB(50, 10, 100, 20),
                image: AssetImage("assets/images/fish_store_record_bg.png"))),
        child: Stack(children: [
          Container(
            height: 65.w,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13.w),
                color: Color((item.fish > 0) ? 0xFFFCE9C7 : 0xFFEDEDED)),
          ),
          Positioned(
            left: 8.w,
            top: 12.w,
            bottom: 12.w,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(9),
              child: Image.network(
                head,
                width: 42.h,
                height: 42.w,
                errorBuilder: (ctx, error, ss) {
                  return Image.asset(
                    item.user_code == meCode
                        ? logic.userManager.user?.defaultHead() ??
                            assetPath("default_head_1.png")
                        : logic.userManager.user?.otherDefaultHead() ??
                            assetPath("default_head_2.png"),
                    width: 42.h,
                    height: 42.w,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
          ),
          Positioned(
              left: 56.w,
              top: 10.w,
              right: 60.w,
              child: Text(
                "${item.desc}",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontFamily: FontFamily.jcytFont,
                    fontSize: 12,
                    color: ColorUtil.color_7C565B),
              )),
          Positioned(
              left: 56.w,
              bottom: 10.w,
              right: 60.w,
              child: Text(
                item.createTime.substring(0, 10),
                style: const TextStyle(
                    fontSize: 11, color: ColorUtil.color_7C565B),
              )),
          Positioned(
              right: 8.w,
              top: 4.w,
              child: Image.asset(assetPath((item.fish > 0)
                  ? "fish_store_record_icon1.png"
                  : "fish_store_record_icon2.png"))),
          Positioned(
              bottom: 3.w,
              right: 4.w,
              child: Container(
                alignment: Alignment.center,
                width: 62.w,
                child: Text(
                  item.fish > 0 ? "+${item.fish}" : "${item.fish}",
                  style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jcytFont,
                      fontSize: 13,
                      color: ColorUtil.color_7C565B),
                ),
              )),
        ]));
  }
}
