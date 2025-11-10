import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/diamond_page_buy_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/debouncer_extension.dart';

import '../../../core/utils/my_toast_util.dart';
import '../../../dialog/diamond_buy_bottom.dart';
import '../../../main.dart';
import '../../../utils/utils.dart';
import '../widget/puy_instructions_widget.dart';
import 'diamond_page_logic.dart';
import 'diamond_page_state.dart';

class DiamondPagePage extends StatelessWidget {
  DiamondPagePage({Key? key}) : super(key: key);

  final DiamondPageLogic logic = Get.put(DiamondPageLogic());
  final DiamondPageState state = Get.find<DiamondPageLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          controller: state.controller,
          child: Column(
            children: [
              _buildLuckyDraw(),
              _buildDiamondBuy(),
              PuyInstructionsWidget(
                text: globalStoreData
                    .globalConfig.value?.stonePagePuyInstructions ?? '',
              ),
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

  /// 抽奖
  _buildLuckyDraw() {
    return Container(
      margin: EdgeInsets.only(top: 20.w),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            margin: EdgeInsets.only(top: 36.w),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  'assets/images/diamond_page_cj_bg.webp',
                  width: 283.w,
                  height: 283.w,
                  fit: BoxFit.fill,
                ),
                Obx(() => state.lotteryList.isNotEmpty
                    ? SizedBox(
                        width: 240.w,
                        height: 240.w,
                        child: FortuneWheel(
                          selected: state.fortuneSelectedController.stream
                              .asBroadcastStream(),
                          items: state.lotteryList,
                          indicators: [],
                          physics: NoPanPhysics(),
                          animateFirst: false,
                          onAnimationEnd: () {
                            logic.handleLotteryResult(state.lotteryButtonStatus.value == 2);
                          },
                        ),
                      )
                    : SizedBox(
                        width: 240.w,
                        height: 240.w,
                      )),
                _getLotteryBtn()
              ],
            ),
          ),
          Image.asset(
            'assets/images/diamond_page_mika.webp',
            width: 97.w,
            height: 63.w,
            fit: BoxFit.fill,
          ),
          Positioned(
            left: 4.w,
            child: Transform.rotate(
              angle: -0.5,
              child: Container(
                width: 93.w,
                height: 54.w,
                alignment: Alignment.center,
                padding: EdgeInsets.only(bottom: 12.w),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                        'assets/images/diamond_page_number_tips.webp'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Obx(() => Text(
                      state.diamondRouletteBean.value != null
                          ? '今日剩余：${state.diamondRouletteBean.value!.remainTimes}次'
                          : '今日剩余：次',
                      style: TextStyle(
                          fontSize: 11.sp, color: ColorUtil.color_7C565B),
                    )),
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 钻石购买
  _buildDiamondBuy() {
    return Obx(() => state.diamondPageBuyBean.value != null
        ? Container(
            width: double.infinity,
            margin: EdgeInsets.only(left: 6.w, right: 6.w, top: 12.w),
            padding: EdgeInsets.only(left: 8.w, top: 8.w),
            child: GridView.builder(
              shrinkWrap: true,
              itemCount: state.diamondPageBuyBean.value!.items!.length,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 4,
                childAspectRatio: 0.83,
              ),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    logic.itemClick(index);
                  }.myThrottle(milliseconds: 3000),
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Container(
                        width: double.infinity,
                        margin: EdgeInsets.only(right: 12.w, top: 12.w),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/images/diamond_page_buy.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.topCenter,
                              children: [
                                Container(
                                  margin: EdgeInsets.only(top: 18.w),
                                  child: Column(
                                    children: [
                                      _getImg(index),
                                      Text(
                                        _getBuyNum(index),
                                        style: TextStyle(
                                          fontSize: 10.sp,
                                          color: ColorUtil.color_7C565B,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Container(
                                  margin: EdgeInsets.only(top: 10.w),
                                  child: Text(
                                    _getLimitText(index),
                                    style: TextStyle(
                                      fontSize: 9.sp,
                                      color: ColorUtil.color_5BA6B0,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              margin: EdgeInsets.only(top: 11.w),
                              child: Text(
                                _getBuyText(index),
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    color: ColorUtil.color_7C565B,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                      ),
                      _getLimitDot(index),
                      _getDoubleImg(index),
                      _getBuyText(index) == '明日再来' ? Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: ColorUtil.color_50ffffff,
                            borderRadius: BorderRadius.circular(16.w),
                          )
                      ) : const SizedBox()
                    ],
                  ),
                );
              },
            ),
          )
        : const SizedBox());
  }

  /// 钻石流水
  _buildList(BuildContext context) {
    return Obx(() => ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.only(top: 0),
          physics: const NeverScrollableScrollPhysics(),
          children: [
            if (state.diamondList.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(left: 12, right: 12),
                width: double.maxFinite,
                child: Image.asset(
                  assetPath("stone_store_list_top.webp"),
                  fit: BoxFit.fill,
                  width: 352.w,
                  height: 92.w,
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
          itemCount: state.diamondList.length,
          itemBuilder: (context, index) {
            return _buildItem(context, index);
          },
        ));
  }

  _buildItem(BuildContext context, int index) {
    final item = state.diamondList[index];
    final meCode = logic.userManager.user?.code;
    final head = (item.userCode == meCode)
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
                color: Color((item.stone! > 0) ? 0xFFFCE9C7 : 0xFFEDEDED)),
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
                    item.userCode == meCode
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
                item.createTime!.substring(0, 10),
                style: const TextStyle(
                    fontSize: 11, color: ColorUtil.color_7C565B),
              )),
          Positioned(
              right: 8.w,
              top: 4.w,
              child: Image.asset(
                  assetPath((item.stone! > 0)
                      ? "stone_store_record_icon1.webp"
                      : "stone_store_record_icon2.webp"),
                  width: 54.w,
                  height: 54.w)),
          Positioned(
              bottom: 3.w,
              right: 4.w,
              child: Container(
                alignment: Alignment.center,
                width: 62.w,
                child: Text(
                  item.stone! > 0 ? "+${item.stone!}" : "${item.stone!}",
                  style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jcytFont,
                      fontSize: 13,
                      color: ColorUtil.color_7C565B),
                ),
              )),
        ]));
  }

  /// 每日限购文案
  String _getLimitText(int index) {
    String str = "";
    if (state.diamondPageBuyBean.value!.items![index].price == 0) {
      if (state.diamondPageBuyBean.value!.hasTaken!) {
        str = '每日限购1/1次';
      } else {
        str = '每日限购0/1次';
      }
    }
    return str;
  }

  /// 免费领取小红点
  Widget _getLimitDot(int index) {
    Widget dot = const SizedBox();
    if (state.diamondPageBuyBean.value!.items![index].price == 0 &&
        !state.diamondPageBuyBean.value!.hasTaken!) {
      dot = Positioned(
          right: 10.w,
          top: 10.w,
          child: Image.asset(
            assetPath("fish_page_img2.webp"),
            width: 13.w,
            height: 13.w,
            fit: BoxFit.fill,
          ));
    }
    return dot;
  }

  /// 首充双倍
  Widget _getDoubleImg(int index) {
    return Obx(() => Visibility(
      visible: state.diamondPageBuyBean.value!.items![index].price != 0
          && !state.diamondPageBuyBean.value!.items![index].isFirstPay(state.diamondPageBuyBean.value?.paidProductIds ?? []),
      child: Positioned(
        right: 0,
        child: Image.asset(
          assetPath("diamond_page_buy_double.webp"),
          width: 61.w,
          height: 36.w,
          fit: BoxFit.fill,
        ),
      ),
    ));
  }

  /// 购买数量
  String _getBuyNum(int index) {
    String num = '';
    if (state.diamondPageBuyBean.value!.items![index].price == 0) {
      num = state.diamondPageBuyBean.value!.items![index].fish!.toString();
    } else {
      num = state.diamondPageBuyBean.value!.items![index].stone!.toString();
    }
    return num;
  }

  /// 购买文案
  String _getBuyText(int index) {
    String text = "";
    if (state.diamondPageBuyBean.value!.items![index].price != 0) {
      text = '¥${state.diamondPageBuyBean.value!.items![index].price!}';
    } else {
      if (state.diamondPageBuyBean.value!.hasTaken!) {
        text = '明日再来';
      } else {
        text = '免费领取';
      }
    }
    return text;
  }

  /// 图片
  Widget _getImg(int index) {
    Widget img = SizedBox(
      width: 68.w,
      height: 68.w,
    );
    if (state.diamondPageBuyBean.value != null) {
      img = img = Image.network(
        state.diamondPageBuyBean.value!.items![index].img!,
        width: 58.w,
        height: 58.w,
      );
    }
    return img;
  }

  /// 抽奖按钮
  Widget _getLotteryBtn() {
    return Positioned(
      child: GestureDetector(
        onTap: () {
          logic.startLottery();
        },
        child: Obx(() => Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              width: 70.w,
              height: 82.w,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(getButtonImage()),
                  fit: BoxFit.fill,
                ),
              ),
              child: state.lotteryButtonStatus.value == 0
                  ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    margin: EdgeInsets.only(right: 12.w, bottom: 24.w),
                    child: Image.asset(
                      assetPath("fish_page_img2.webp"),
                      width: 13.w,
                      height: 13.w,
                      fit: BoxFit.fill,
                    ),
                  )
                ],
              ): const SizedBox(),
            ),
            if(state.lotteryButtonStatus.value == 1)
            Positioned(
              bottom: 9.w,
              child: Container(
                width: 42.w,
                height: 14.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(7.w))),
                alignment: Alignment.center,
                child: Text(
                  state.coolDownRemainTime.value,
                  style: TextStyle(
                    fontSize: 9.sp,
                    color: ColorUtil.color_7C565B,
                    fontWeight: FontWeight.w700
                  ),
                ),
                ),
              ),
          ],
        )),
      ),
    );
  }

  /// 获取按钮图片
  String getButtonImage() {
    String img = "";
    switch (state.lotteryButtonStatus.value) {
      case 0:
        img = 'assets/images/diamond_page_lottery_mf.webp';
      case 1:
        img = 'assets/images/diamond_page_lottery_lq.webp';
      case 2:
        img = 'assets/images/diamond_page_lottery_ad.webp';
      case 3:
        img = 'assets/images/diamond_page_lottery_lq.webp';
    }
    return img;
  }
}
