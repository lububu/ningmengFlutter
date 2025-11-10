import 'dart:async';
import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/main.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/phone/widget/phone_calendar.dart';
import 'package:mika/view/phone/widget/phone_fresh_goods_dialog.dart';
import 'package:mika/view/phone/widget/phone_live_page.dart';
import 'package:mika/view/phone/widget/phone_main_page.dart';
import 'package:mika/view/phone/widget/phone_mi_circle.dart';
import 'package:mika/view/utils/global_utils.dart';
import 'package:mika/view/widgets/currency_widget.dart';

import '../../core/audio/audio_player_util.dart';
import '../../user/user_center.dart';
import '../../utils/Analytics.dart';
import 'logic.dart';
import 'state.dart';

class PhonePage extends StatefulWidget {
  PhonePage({Key? key}) : super(key: key);

  @override
  State<PhonePage> createState() => PhoneViewState();
}

class PhoneViewState extends State<PhonePage> with TickerProviderStateMixin {
  final PhoneLogic logic = Get.put(PhoneLogic());
  final PhoneState state = Get.find<PhoneLogic>().state;
  final UserManager userManager = Get.find<UserManager>();
  GlobalKey? userFishIcon = GlobalKey();
  GlobalKey? rewardFishIcon = GlobalKey();
  var showFishAnimation = false;
  late AnimationController _controller;
  late Animation<Offset> _positionAnimation;
  late Animation<double> _sizeAnimation;
  var beyCount = 1;

  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;
  StreamSubscription? _subscription;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          logic.confirmResult();
          setState(() => (showFishAnimation = false)); // 动画完成隐藏
        }
      });

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.8,
    ).animate(
      CurvedAnimation(
        parent: _scaleController,
        curve: Curves.easeInOut,
      ),
    );

    _subscription = state.rewardResult.listen((d) {
      if (d != null) {
        _scaleController.repeat(reverse: true);
      } else {
        _scaleController.stop();
      }
    });
  }

  var isStartFastAddCount = false;
  var duration = 1000;

  startFastAddCount(bool add, {bool forceStart = true}) async {
    if (forceStart) {
      isStartFastAddCount = true;
      duration = 1000;
    }
    if (isStartFastAddCount) {
      var count = beyCount + (add ? 1 : -1);
      if (count > 99) {
        count = 99;
        stopFastAddCount();
      }
      if (count < 1) {
        count = 1;
      }
      setState(() {
        beyCount = count;
      });
      duration = max(duration - 200, 100);

      Future.delayed(Duration(milliseconds: duration), () {
        startFastAddCount(add, forceStart: false);
      });
    }
  }

  stopFastAddCount() {
    isStartFastAddCount = false;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        print("跳出：${didPop}");
        if (!didPop) {
          logic.backPress();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,

        ///拦截返回
        body: Stack(
          fit: StackFit.expand,
          alignment: Alignment.topLeft,
          children: [
            Center(
              child: SizedBox(
                width: 286.w,
                height: 590.w,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Positioned(
                        left: 17.w,
                        right: 17.w,
                        bottom: 71.w,
                        top: 14.w,
                        child: Image.asset(
                          assetPath("phone_bg.png"),
                          fit: BoxFit.fill,
                        )),
                    Obx(() => _buildPhone()),
                    _buildPhoneTopicon(),
                    Obx(() => _buildGoodsDetailDialog()),
                    Obx(() => (state.showPatchDialog.value >= 0)
                        ? _buildPathSignDialog()
                        : const SizedBox()),
                    Obx(() => (state.rewardResult.value != null)
                        ? _buildRewardDialog()
                        : const SizedBox()),
                    Obx(() => (state.showLive.value)
                        ? _buildLive()
                        : const SizedBox()),
                    Obx(() {
                      return Positioned(
                          left: 0,
                          top: 0,
                          right: 0,
                          bottom: 0,
                          child: Stack(
                            children: state.widgetStack.value,
                          ));
                    }),
                    Obx(() => (state.showFishNotEnoughDialog.value)
                        ? _buildFreshNotEnoughDialog()
                        : const SizedBox()),
                    IgnorePointer(
                      child: Image.asset(
                        assetPath("phone_mask.png"),
                        fit: BoxFit.fill,
                      ),
                    ),
                    Align(
                        alignment: Alignment.bottomCenter,
                        child: GestureDetector(
                          onTap: () {
                            logic.backPress();
                          },
                          child: Container(
                            margin: EdgeInsets.only(bottom: 17.w, left: 10.w),
                            width: 50,
                            height: 50,
                            color: Colors.transparent,
                          ),
                        )),
                  ],
                ),
              ),
            ),
            _buildGoldCount(),
            if (showFishAnimation)
              AnimatedBuilder(
                animation:
                    Listenable.merge([_positionAnimation, _sizeAnimation]),
                builder: (context, child) {
                  return Transform.translate(
                    offset: _positionAnimation.value,
                    child: Transform.scale(
                      scale: _sizeAnimation.value,
                      child: Container(
                        margin: EdgeInsets.only(bottom: 40.w),
                        child: Image.asset(
                          assetPath("daily_sign_result_fish_img.png"),
                        ),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Positioned _buildPhoneTopicon() {
    return Positioned(
        left: 0,
        top: 25.w,
        right: 0.w,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 4.w,
          children: [
            Container(
              width: 7.w,
              height: 7.w,
              decoration: BoxDecoration(
                  color: const Color(0xffEBE8E9),
                  borderRadius: BorderRadius.circular(5.w)),
            ),
            Container(
              width: 29.w,
              height: 7.w,
              decoration: BoxDecoration(
                  color: const Color(0xffEBE8E9),
                  borderRadius: BorderRadius.circular(5.w)),
            )
          ],
        ));
  }

  @override
  void dispose() {
    userFishIcon = null;
    rewardFishIcon = null;
    _scaleController.dispose();
    _controller.dispose();
    _subscription?.cancel();
    super.dispose();
  }

  // 计算目标位置和初始位置
  void _calculatePositions(BuildContext context) {
    // 获取目标容器的全局坐标
    final RenderBox targetBox =
        userFishIcon?.currentContext?.findRenderObject() as RenderBox;
    final _targetPosition = targetBox.localToGlobal(
        Offset(targetBox.size.width / 2, targetBox.size.height / 2));

    // 获取需要飞跃container初始中心点坐标
    final RenderBox startBox =
        rewardFishIcon?.currentContext?.findRenderObject() as RenderBox;
    final _initialPosition = startBox.localToGlobal(
        Offset(startBox.size.width / 2, startBox.size.height / 2));

    // 更新动画偏移量（从初始中心到目标位置）
    _positionAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: _targetPosition - _initialPosition,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _sizeAnimation = Tween<double>(begin: 1, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.9, 1, curve: Curves.easeOut), // 前半段完成缩放
      ),
    );
  }

  Future<void> _startAnimation(BuildContext context) async {
    if (!_controller.isAnimating) {
      // 确保先计算位置
      _calculatePositions(context);
      setState(() => showFishAnimation = true);
      _controller.reset();
      _controller.forward();
    }
  }

  _buildLive() {
    return AnimatedOpacity(
      opacity: state.liveAlpha.value,
      duration: const Duration(milliseconds: 300),
      child: GestureDetector(
        onTap: () {
          logic.hidLive();
        },
        child: PhoneLivePage(),
      ),
    );
  }

  _buildPhone() {
    return Stack(
      children: [
        if (state.tabSelectIndex.value == 0) _buildPhoneMainStatus(),
        if (state.tabSelectIndex.value == 1) _buildGoods(),
        if (state.tabSelectIndex.value == 2) PhoneCalenderWidget(),
        if (state.tabSelectIndex.value == 3) MiCircleWidget()
      ],
    );
  }

  _buildPhoneMainStatus() {
    return PhoneMainPage();
  }

  _buildGoldCount() {
    return Positioned(
        right: 18.w,
        top: 51.w,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 12.w,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                Get.toNamed(Routes.fishStore,
                    preventDuplicates: false,
                    arguments: {"entranceName": "手机顶部"});
              },
              child: FishWidget(
                key: userFishIcon,
              ),
            ),
            GestureDetector(
              onTap: () {
                Get.toNamed(Routes.fishStore,
                    preventDuplicates: false,
                    arguments: {"index": 1, "entranceName": "手机顶部"});
              },
              child: DiamondWidget(),
            )
          ],
        ));
  }

  ///宜家页面
  _buildGoods() {
    ssReportSSEEvent('furniture_store_im');
    return Stack(
      children: [
        Positioned(
          top: 59.w,
          left: 30.w,
          right: 33.w,
          bottom: 71.w,
          child: Container(
            alignment: Alignment.topCenter,
            child: Obx(() => GridView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  childAspectRatio: 102 / 125,
                  crossAxisSpacing: 18,
                ),
                itemCount: state.phoneShopItems.length,
                itemBuilder: (context, index) {
                  return _buildItems(state.phoneShopItems.elementAt(index));
                })),
          ),
        ),
        Positioned(
          top: 339.w,
          left: 30.w,
          right: 33.w,
          height: 110.w,
          child: _buildFiveItems(),
        ),
        Positioned(
          left: 38.w,
          bottom: 93.w,
          child: Container(
            width: 71.w,
            height: 22.w,
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(15)),
            padding: EdgeInsets.only(left: 16.w),
            alignment: Alignment.center,
            child: Obx(() {
              return Text(
                state.surplusTime.value,
                style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF7C565B),
                    fontWeight: FontWeight.w700),
              );
            }),
          ),
        ),
        Positioned(
          left: 32.w,
          bottom: 93.w,
          child: Image.asset(
            width: 23.w,
            height: 23.w,
            assetPath("phone_store_clock_icon.webp"),
          ),
        ),
        Positioned(
          right: 32.w,
          bottom: 87.w,
          child: GestureDetector(
            onTap: () {
              if (fastClick()) {
                return;
              }
              logic.putPage(PhoneFreshGoodsDialog());
            },
            child: Image.asset(
              width: 91.w,
              height: 36.w,
              assetPath("phone_exchange_icon.webp"),
            ),
          ),
        ),
        Positioned(
          left: 25.w,
          top: 30.w,
          child: GestureDetector(
            onTap: () {
              if (fastClick()) {
                return;
              }
              if (state.forceShowGoodsPage.value) {
                Get.back();
                return;
              }
              state.tabSelectIndex.value = 0;
            },
            child: Container(
              padding: EdgeInsets.only(left: 5.w, right: 5.w, top: 6.w),
              child: Image.asset(
                width: 23.w,
                height: 23.w,
                fit: BoxFit.fill,
                assetPath("phone_back_icon.png"),
              ),
            ),
          ),
        ),
      ],
    );
  }

  _buildItems(Furniture? elementAt) {
    print("item刷新");
    if (elementAt == null) {
      return SizedBox();
    }
    return GestureDetector(
      onTap: () {
        beyCount = 1;
        logic.showDetail(elementAt);
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            assetPath("phone_goods_item_bg.webp"),
            fit: BoxFit.fill,
          ),
          Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: 23.w,
              child: Container(
                alignment: Alignment.center,
                padding: EdgeInsets.all(10.w),
                child: CachedNetworkImage(
                  alignment: Alignment.center,
                  fit: BoxFit.scaleDown,
                  imageUrl: elementAt!.popImg ?? "",
                  errorWidget: (context, url, error) {
                    return Image.asset(
                      assetPath("phone_store_default_furniture.webp"),
                      width: 45.w,
                      height: 45.w,
                    );
                  },
                ),
              )),
          if (globalStoreData.mProperty.value?.isVip() == true)
            Positioned(
                left: 0,
                top: 0,
                child: Container(
                  width: 59.w,
                  padding: EdgeInsets.only(right: 6.w),
                  height: 17.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage(
                              assetPath("phone_store_discount_bg.webp")))),
                  child: Text(
                    "月卡 ${elementAt!.discount}折",
                    style: TextStyle(
                        height: 1,
                        color: Colors.white,
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: FontFamily.jcytFont),
                  ),
                )),
          if (elementAt!.count > 0)
            Positioned(
              right: 3.w,
              top: 4.w,
              child: Image.asset(
                  width: 28.w,
                  height: 19.w,
                  fit: BoxFit.fill,
                  assetPath("phone_good_recived.png")),
            ),
          // Positioned(
          //   left: 5.w,
          //   top: 3.w,
          //   child: Container(
          //     width: 29.w,
          //     alignment: Alignment.center,
          //     height: 14.w,
          //     decoration: BoxDecoration(
          //       image: DecorationImage(
          //         image: AssetImage(assetPath("phone_goods_type_bg.webp")),
          //         fit: BoxFit.fill,
          //       ),
          //     ),
          //     child: Text(
          //       elementAt.cate?.parentCateName ?? "",
          //       style: const TextStyle(
          //           color: Color(0xFFB9D3EE),
          //           fontSize: 9,
          //           fontFamily: FontFamily.jcytFont,
          //           fontWeight: FontWeight.w700),
          //     ),
          //   ),
          // ),
          Positioned(
            bottom: 7.w,
            left: 0,
            right: 0,
            child: Row(
              spacing: 3.w,
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  assetPath("fish_icon.png"),
                  width: 17.w,
                  height: 17,
                ),
                Text(
                  (globalStoreData.mProperty.value?.isVip() == true)
                      ? elementAt.discountedFish.toString()
                      : elementAt.fish.toString(),
                  style: TextStyle(
                      color: const Color(0xFFE57DAE),
                      fontSize: 11.sp,
                      fontFamily: FontFamily.jcytFont,
                      fontWeight: FontWeight.w700),
                ),
                if (globalStoreData.mProperty.value?.isVip() == true)
                  Text(
                    elementAt.fish.toString(),
                    style: TextStyle(
                        color: const Color(0xFFEFADC4),
                        fontSize: 11.sp,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: const Color(0xFFEFADC4),
                        decorationThickness: 2.0,
                        fontFamily: FontFamily.jcytFont,
                        fontWeight: FontWeight.w700),
                  )
              ],
            ),
          )
        ],
      ),
    );
  }

  _buildFiveItems() {
    final elementAt = state.detailFurnitureHard.value;
    return Obx(() {
      return (state.detailFurnitureHard.value != null)
          ? GestureDetector(
              onTap: () {
                if (elementAt.count > 0) {
                  return;
                }
                beyCount = 1;
                logic.showDetail(elementAt);
              },
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    assetPath("phone_store_goods_big_bg.webp"),
                    fit: BoxFit.fill,
                  ),
                  Positioned(
                      left: 14.w,
                      top: 0,
                      bottom: 0,
                      child: CachedNetworkImage(
                        imageUrl: elementAt!.popImg ?? "",
                        width: 83.w,
                        errorWidget: (context, url, error) {
                          return Image.asset(
                            assetPath("phone_store_default_furniture.webp"),
                            width: 45.w,
                            height: 45.w,
                          );
                        },
                      )),
                  Positioned(
                    bottom: 24.w,
                    right: 18.w,
                    child: Container(
                      height: 26.w,
                      width: 87.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: const Color(0xFFFFE2EB),
                          borderRadius: BorderRadius.circular(10.w)),
                      child: Row(
                        spacing: 3.w,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            assetPath("fish_icon.png"),
                            width: 17,
                            height: 17,
                          ),
                          Text(
                            (globalStoreData.mProperty.value?.isVip() == true)
                                ? elementAt.discountedFish.toString()
                                : elementAt.fish.toString(),
                            style: TextStyle(
                                color: const Color(0xFFE57DAE),
                                fontSize: 11.sp,
                                fontFamily: FontFamily.jcytFont,
                                fontWeight: FontWeight.w700),
                          ),
                          if (globalStoreData.mProperty.value?.isVip() == true)
                            Text(
                              elementAt.fish.toString(),
                              style: TextStyle(
                                  color: const Color(0xFFEFADC4),
                                  fontSize: 11.sp,
                                  decoration: TextDecoration.lineThrough,
                                  decorationColor: const Color(0xFFEFADC4),
                                  decorationThickness: 2.0,
                                  fontFamily: FontFamily.jcytFont,
                                  fontWeight: FontWeight.w700),
                            )
                        ],
                      ),
                    ),
                  ),
                  if (globalStoreData.mProperty.value?.isVip() == true)
                    Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          width: 59.w,
                          height: 17.w,
                          alignment: Alignment.center,
                          padding: EdgeInsets.only(right: 6.w),
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  fit: BoxFit.fill,
                                  image: AssetImage(assetPath(
                                      "phone_store_discount_bg.webp")))),
                          child: Text(
                            "月卡 ${elementAt!.discount}折",
                            style: TextStyle(
                                height: 1,
                                color: Colors.white,
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w700,
                                fontFamily: FontFamily.jcytFont),
                          ),
                        )),
                  Positioned(
                    top: 25.w,
                    right: 18.w,
                    child: Container(
                      height: 26.w,
                      width: 87.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: const Color(0xFFFFE2EB),
                          borderRadius: BorderRadius.circular(10.w)),
                      child: Text(
                        "硬装 : ${state.hardFurnitureType.value}",
                        style: const TextStyle(
                            color: Color(0xFF7C565B),
                            fontSize: 11,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  if (elementAt!.count > 0)
                    Container(
                      decoration: BoxDecoration(
                          color: const Color(0x7F000000),
                          borderRadius: BorderRadius.circular(15)),
                      child: Image.asset(
                          assetPath("phone_goods_five_recived.png")),
                    ),
                ],
              ),
            )
          : SizedBox();
    });
  }

  ///显示刷新弹窗
  _buildFreshDialog() {}

  ///显示鱼干不够弹窗
  _buildFreshNotEnoughDialog() {
    return Stack(
      fit: StackFit.expand,
      alignment: Alignment.topCenter,
      children: [
        Positioned(
            left: 17,
            top: 14,
            right: 17,
            bottom: 71,
            child: GestureDetector(
              onTap: () {
                state.showFishNotEnoughDialog.value = false;
              },
              child: Container(
                width: double.infinity,
                height: double.infinity,
                padding: EdgeInsets.all(10.w),
                color: const Color(0x99070000),
              ),
            )),
        Positioned(
          top: 141.w,
          left: 34.w,
          right: 34.w,
          child: UnconstrainedBox(
            child: Image.asset(
              assetPath("phone_dialog_bg.webp"),
              fit: BoxFit.fill,
              width: 218.w,
              height: 251.w,
            ),
          ),
        ),
        Container(
            alignment: Alignment.topCenter,
            padding: EdgeInsets.only(top: 175.w),
            child: Image.asset(assetPath("phone_fish_not_enough_icon.png"))),
        Container(
            alignment: Alignment.bottomCenter,
            padding: EdgeInsets.only(bottom: 150.w),
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () => state.showFishNotEnoughDialog.value = false,
              child: Container(
                color: Colors.transparent,
                padding: EdgeInsets.all(15.w),
                child: Image.asset(
                    width: 21.w,
                    height: 21.w,
                    fit: BoxFit.fill,
                    assetPath("phone_dialog_close.webp")),
              ),
            )),
        Positioned(
            top: 270.w,
            left: 0,
            right: 0,
            child: Text(
              "没有足够的小鱼干！",
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Color(0xFF7C565B),
                  fontWeight: FontWeight.w700,
                  fontSize: 12.sp),
            )),
        Positioned(
            top: 309.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.toNamed(Routes.fishStore, preventDuplicates: false);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.only(bottom: 2.w),
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(assetPath(
                                "phone_dialog_button_bg_yellow.webp")))),
                    width: 106.w,
                    height: 38.w,
                    child: Text(
                      "去鱼干商店",
                      style: TextStyle(
                          color: const Color(0xFF7C565B), fontSize: 12.sp),
                    ),
                  ),
                ),
              ],
            )),
      ],
    );
  }

  ///显示商品详情
  _buildGoodsDetailDialog() {
    if (state.detailFurniture.value == null ||
        state.showFishNotEnoughDialog.value) {
      return const SizedBox();
    }
    ssReportSSEEvent("furniture_page_im",
        parameters: logic.findFurnitureEvent(state.detailFurniture.value));
    return Stack(
      fit: StackFit.expand,
      alignment: Alignment.topCenter,
      children: [
        Positioned(
            left: 17.w,
            top: 14.w,
            right: 17.w,
            bottom: 71.w,
            child: GestureDetector(
              onTap: () => state.detailFurniture.value = null,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                padding: EdgeInsets.all(10.w),
                color: const Color(0x99070000),
              ),
            )),
        Positioned(
          top: 141.w,
          left: 34.w,
          right: 34.w,
          child: Image.asset(
            assetPath("phone_dialog_bg.webp"),
            fit: BoxFit.fill,
            width: 218.w,
            height: 286.w,
          ),
        ),
        Container(

            ///商品图片
            alignment: Alignment.topCenter,
            padding: EdgeInsets.only(
                top: (state.detailFurniture.value?.justReplace() ?? true)
                    ? 185.w
                    : 167.w),
            child: Container(
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                  color: Color(0xFFFFF2DD), shape: BoxShape.circle),
              width: 107.w,
              height: 107.w,
              padding: EdgeInsets.all(20.w),
              child: CachedNetworkImage(
                imageUrl: state.detailFurniture.value?.popImg ?? "",
                alignment: Alignment.center,
                errorWidget: (context, url, error) => const SizedBox(),
              ),
            )),
        Container(
          alignment: Alignment.topCenter,
          margin: EdgeInsets.only(
              top: (state.detailFurniture.value?.justReplace() ?? true)
                  ? 301.w
                  : 283.w),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                width: 91.w,
                height: 27.w,
                assetPath("phone_goods_detail_fish_bg.webp"),
                fit: BoxFit.fill,
              ),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Image.asset(
                  assetPath("fish_icon.png"),
                  width: 17,
                  height: 17,
                ),
                Text(
                  (((globalStoreData.mProperty.value?.isVip() == true)
                              ? (state.detailFurniture.value!.discountedFish ??
                                  0)
                              : ((state.detailFurniture.value!.fish ?? 0))) *
                          beyCount)
                      .toString(),
                  style: TextStyle(
                      color: const Color(0xFFE57DAE),
                      fontSize: 12.sp,
                      fontFamily: FontFamily.jcytFont,
                      fontWeight: FontWeight.w700),
                )
              ])
            ],
          ),
        ),

        ///原价
        if (globalStoreData.mProperty.value?.isVip() == true)
          Positioned(
              top: (state.detailFurniture.value?.justReplace() ?? true)
                  ? 330.w
                  : 311.w,
              child: Text(
                ((state.detailFurniture.value!.fish ?? 0) * beyCount)
                    .toString(),
                style: TextStyle(
                    color: Color(0xFFEFADC4),
                    fontSize: 11.sp,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: const Color(0xFFEFADC4),
                    decorationThickness: 2.0,
                    fontWeight: FontWeight.w600),
              )),
        Container(
          alignment: Alignment.topCenter,
          margin: EdgeInsets.only(
              top: (state.detailFurniture.value?.justReplace() ?? true)
                  ? 284.w
                  : 266.w),
          child: Image.asset(assetPath("phone_goods_detail_icon1.png")),
        ),
        if (!(state.detailFurniture.value?.justReplace() ?? true))

          ///地饰只能买一个
          Container(
            alignment: Alignment.topCenter,
            margin: EdgeInsets.only(top: 320.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onLongPressEnd: (_) {
                    stopFastAddCount();
                  },
                  onLongPressStart: (_) {
                    startFastAddCount(false);
                  },
                  onTap: () {
                    if (beyCount == 1) {
                      return;
                    }
                    setState(() {
                      beyCount--;
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    padding: const EdgeInsets.only(
                        right: 4, top: 15, left: 20, bottom: 15),
                    child: Opacity(
                      opacity: beyCount > 1 ? 1 : 0,
                      child: Image.asset(assetPath("phone_count_minus.png")),
                    ),
                  ),
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(assetPath("phone_detail_count_bg.png")),
                    Text(
                      "${(beyCount).toString()}",
                      style: const TextStyle(
                          color: Color(0xFF7C565B),
                          fontSize: 12,
                          fontWeight: FontWeight.w700),
                    )
                  ],
                ),
                GestureDetector(
                  child: Container(
                    color: Colors.transparent,
                    padding: const EdgeInsets.only(
                        left: 4, top: 15, right: 20, bottom: 15),
                    child: Opacity(
                      opacity: beyCount >= 99 ? 0 : 1,
                      child: Image.asset(
                        assetPath("phone_count_add.png"),
                      ),
                    ),
                  ),
                  onLongPress: () {},
                  onLongPressEnd: (_) {
                    stopFastAddCount();
                  },
                  onLongPressStart: (_) {
                    startFastAddCount(true);
                  },
                  onTap: () {
                    if (beyCount >= 99) {
                      return;
                    }
                    setState(() {
                      beyCount++;
                    });
                  },
                ),
              ],
            ),
          ),
        Container(
            alignment: Alignment.bottomCenter,
            padding: EdgeInsets.only(bottom: 125.w),
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                state.detailFurniture.value = null;
              },
              child: Container(
                padding: EdgeInsets.all(15.w),
                child: Image.asset(
                    width: 21.w,
                    height: 21.w,
                    fit: BoxFit.fill,
                    assetPath("phone_dialog_close.webp")),
              ),
            )),
        Positioned(
            bottom: 194.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    if ((state.detailFurniture.value!.fish ?? 0) * beyCount >
                        (globalStoreData.fishCount.value)) {
                      state.showFishNotEnoughDialog.value = true;
                    } else {
                      logic.beyGoods(state.detailFurniture.value!, beyCount);
                    }
                  },
                  child: Image.asset(
                      assetPath("phone_goods_detail_bey_button.png")),
                ),
              ],
            )),
        if (globalStoreData.mProperty.value?.isVip() == true)
          Positioned(
              top: 142.w,
              left: 36.w,
              child: Container(
                width: 89.w,
                padding: EdgeInsets.only(right: 6.w),
                height: 26.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.fill,
                        image: AssetImage(
                            assetPath("phone_store_discount_bg.webp")))),
                child: Text(
                  "月卡 ${state.detailFurniture.value!.discount}折",
                  style: TextStyle(
                      height: 1,
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jcytFont),
                ),
              )),
        Positioned(
          ///分类icon
          top: 150.w,
          right: 40.w,
          child: Container(
            alignment: Alignment.center,
            child: CachedNetworkImage(
              scale: 3,
              imageUrl: state.detailFurniture.value?.cate?.icon ?? "",
              fit: BoxFit.fill,
            ),
          ),
        ),
      ],
    );
  }

  ///显示补签弹窗
  _buildPathSignDialog() {
    ssReportSSEEvent("sign_in_replenish_page_im", parameters: {
      "replenish_award": logic.findPassRewardEvent(state.showPatchDialog.value),
      "week_award": logic.findFullRewardEvent()
    });
    return Stack(
      fit: StackFit.expand,
      alignment: Alignment.topCenter,
      children: [
        Positioned(
            left: 17,
            top: 14,
            right: 17,
            bottom: 71,
            child: GestureDetector(
              onTap: () {
                logic.backPress();
              },
              child: Container(
                width: double.infinity,
                height: double.infinity,
                padding: EdgeInsets.all(10.w),
                color: const Color(0x99070000),
              ),
            )),
        Positioned(
          top: 141.w,
          left: 34.w,
          right: 34.w,
          child: Image.asset(
            assetPath("phone_dialog_bg.webp"),
            fit: BoxFit.fill,
            width: 218.w,
            height: 251.w,
          ),
        ),
        Container(
            alignment: Alignment.topCenter,
            padding: EdgeInsets.only(top: 175.w),
            child: Image.asset(assetPath("daily_sign_patch_dialog_icon.png"))),
        Container(
            alignment: Alignment.bottomCenter,
            padding: EdgeInsets.only(bottom: 150.w),
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () => state.showPatchDialog.value = -1,
              child: Container(
                padding: EdgeInsets.all(15.w),
                child: Image.asset(
                    width: 21.w,
                    height: 21.w,
                    fit: BoxFit.fill,
                    assetPath("phone_dialog_close.webp")),
              ),
            )),
        Positioned(
            top: 270.w,
            left: 0,
            right: 0,
            child: Text(
              "看个小视频补签一下吧！",
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Color(0xFF7C565B),
                  fontWeight: FontWeight.w700,
                  fontSize: 12.sp),
            )),
        Positioned(
            top: 309.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                GestureDetector(
                    onTap: () {
                      logic.patchSign(state.showPatchDialog.value);
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: 106.w,
                      height: 38.w,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(assetPath(
                                  "phone_dialog_button_bg_yellow.webp")))),
                      padding: EdgeInsets.only(bottom: 2.w),
                      child: Text(
                        "补签",
                        style: TextStyle(
                            color: Color(0xFF7C565B), fontSize: 12.sp),
                      ),
                    )),
              ],
            )),
      ],
    );
  }

  ///显示结果弹窗
  _buildRewardDialog() {
    return Stack(
      fit: StackFit.expand,
      alignment: Alignment.topCenter,
      children: [
        Positioned(
            left: 17,
            top: 14,
            right: 17,
            bottom: 71,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              padding: EdgeInsets.all(10.w),
              color: const Color(0x99070000),
            )),
        Positioned(
            left: 0.w,
            right: 0,
            top: 207.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedBuilder(
                    animation: _scaleAnimation,
                    builder: (context, c) {
                      return Transform.scale(
                        scale: _scaleAnimation.value,
                        child: Image.asset(assetPath("gain_bg.png")),
                      );
                    }),
                if (state.rewardResult.value?.furniture?.popImg != null)
                  CachedNetworkImage(
                    imageUrl: state.rewardResult.value?.furniture?.popImg ?? "",
                    width: 88.w,
                    height: 76.w,
                  )
                else
                  showFishAnimation
                      ? const SizedBox()
                      : Image.asset(
                          key: rewardFishIcon,
                          assetPath("daily_sign_result_fish_img.png"),
                        )
              ],
            )),
        Positioned(
            top: 172.w,
            left: 0,
            right: 0,
            child: Text(
              "${state.rewardResult?.value?.furniture?.name ?? "小鱼干"}x${state.rewardResult.value?.count ?? "1"}",
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 15.sp),
            )),
        Positioned(
            top: 363.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    onRewardConfirm();
                  },
                  child: Container(
                    width: 91.w,
                    height: 36.w,
                    alignment: Alignment.center,
                    padding: EdgeInsets.only(bottom: 2.w),
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(assetPath(
                                "phone_dialog_button_bg_yellow.webp")))),
                    child: Text(
                      "收下",
                      style:
                          TextStyle(color: Color(0xFF7C565B), fontSize: 12.sp),
                    ),
                  ),
                ),
              ],
            )),
      ],
    );
  }

  onRewardConfirm() {
    final item = state.rewardResult.value;
    if (item == null) {
      return;
    }
    if (item.type == "fish") {
      _startAnimation(context);
      AudioPlayerUtil.play('audio/reward/reward.mp3');
    } else {
      AudioPlayerUtil.play('audio/furniture/furniture.mp3');
      logic.confirmResult();
    }
  }
}
