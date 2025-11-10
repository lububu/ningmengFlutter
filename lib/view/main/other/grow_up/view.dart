import 'dart:async';
import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/view/utils/animation_widget.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../user/user_center.dart';
import '../../../../utils/utils.dart';
import 'logic.dart';
import 'state.dart';

///成长升级弹窗
class GrowUpPage extends StatefulWidget {
  GrowUpPage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return GrowUpPageState();
  }
}

class GrowUpPageState extends State<GrowUpPage>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late AnimationController _controller;

  final GrowUpLogic logic = Get.put(GrowUpLogic());
  final GrowUpState state = Get.find<GrowUpLogic>().state;
  var inAnimation = false;
  UserManager userManager = Get.find<UserManager>();
  StreamSubscription? _subscription;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      value: 0,
      vsync: this,
      duration: const Duration(seconds: 5),
    );
    _subscription = state.totalCount.listen(_totalCountChange);
    WidgetsBinding.instance.addObserver(this);
  }

  _totalCountChange(int count) {
    if (count >= 6) {
      _controller.repeat();
    } else {
      _controller.stop();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // 从后台恢复（包括息屏回来）
      logic.onResume();
      print("应用回到前台");
    } else if (state == AppLifecycleState.paused) {
      // 进入后台（包括息屏）
      logic.onPause();
      print("应用进入后台");
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _subscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // 新增方法：处理拖拽开始
  void _onDragStarted(int piece) {
    state.showGuide.value = false;
    MySPUtil.set("show_grow_up_guide", false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtil.color_F9F7F5,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(assetPath("grow_up_bg.png")),
          ListView(
            padding: const EdgeInsets.only(top: 80),
            shrinkWrap: true,
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 16, right: 16, top: 10),
                  child: Obx(() => Stack(
                        children: [
                          Image.asset(
                            width: double.maxFinite,
                            assetPath("egg_page_top_content_bg.png"),
                            fit: BoxFit.fill,
                          ),
                          Positioned(
                            top: 18,
                            left: 21,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: CachedNetworkImage(
                                    imageUrl: userManager.user?.head ?? "",
                                    width: 56.w,
                                    height: 56.w,
                                    errorWidget: (context, error, stackTrace) {
                                      return Image.asset(
                                          fit: BoxFit.fill,
                                          width: 56.w,
                                          height: 56.w,
                                          userManager.rxUser.value
                                                  ?.defaultHead() ??
                                              assetPath("default_head_1.webp"));
                                    },
                                  ),
                                ),
                                Image.asset(
                                  assetPath("home_head_bg.png"),
                                  width: 61,
                                  height: 61,
                                  fit: BoxFit.fill,
                                )
                              ],
                            ),
                          ),
                          Positioned(
                            top: 18,
                            right: 21,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        userManager.user?.other_user?.head ??
                                            "",
                                    width: 56.w,
                                    height: 56.w,
                                    errorWidget: (context, error, stackTrace) {
                                      return Image.asset(
                                          fit: BoxFit.fill,
                                          width: 56.w,
                                          height: 56.w,
                                          userManager.rxUser.value
                                                  ?.otherDefaultHead() ??
                                              assetPath("default_head_2.webp"));
                                    },
                                  ),
                                ),
                                Image.asset(
                                  assetPath("home_head_bg.png"),
                                  width: 61,
                                  height: 61,
                                  fit: BoxFit.fill,
                                )
                              ],
                            ),
                          ),
                          Align(
                            alignment: Alignment.topCenter,
                            child: Container(
                              margin: const EdgeInsets.only(top: 22),
                              child: Column(
                                spacing: 3,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(state.levelWord.value,
                                      style: const TextStyle(
                                          color: ColorUtil.color_7C565B,
                                          fontSize: 11,
                                          fontFamily: FontFamily.jcytFont,
                                          fontWeight: FontWeight.w700)),
                                  Image.asset(assetPath("egg_page_arrow.png"))
                                ],
                              ),
                            ),
                          ),
                          Obx(() => Positioned(
                              left: 95,
                              right: 95,
                              top: 46,
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Image.asset(assetPath(
                                      (state.meFixIndex.value.length >= 1)
                                          ? "egg_hart_yellow.png"
                                          : "egg_hart_gray.png")),
                                  Image.asset(assetPath(
                                      (state.meFixIndex.value.length >= 2)
                                          ? "egg_hart_yellow.png"
                                          : "egg_hart_gray.png")),
                                  Image.asset(assetPath(
                                      (state.meFixIndex.value.length >= 3)
                                          ? "egg_hart_yellow.png"
                                          : "egg_hart_gray.png")),
                                  Image.asset(assetPath(
                                      (state.otherFixIndex.value.length >= 3)
                                          ? "egg_hart_pink.png"
                                          : "egg_hart_gray.png")),
                                  Image.asset(assetPath(
                                      (state.otherFixIndex.value.length >= 2)
                                          ? "egg_hart_pink.png"
                                          : "egg_hart_gray.png")),
                                  Image.asset(assetPath(
                                      (state.otherFixIndex.value.length >= 1)
                                          ? "egg_hart_pink.png"
                                          : "egg_hart_gray.png")),
                                ],
                              )))
                        ],
                      ))),
              Transform.translate(
                offset: const Offset(0, -8),
                child: Obx(() {
                  return Container(
                    height: 495.w,
                    width: 342.w,
                    child: Stack(
                      alignment: Alignment.topCenter,
                      fit: StackFit.expand,
                      children: [
                        Positioned(
                            top: 18.w,
                            right: 16.w,
                            left: 16.w,
                            child: Image.asset(
                              assetPath("grow_up_edit_bg.png"),
                              fit: BoxFit.fill,
                            )),
                        Positioned(
                            left: 56,
                            right: 56,
                            top: 84,
                            child: AnimatedOpacity(
                              opacity: ((state.otherFixIndex.value.length +
                                          state.meFixIndex.value.length) >=
                                      6)
                                  ? 0
                                  : 1,
                              duration: const Duration(milliseconds: 300),
                              child: Container(
                                alignment: Alignment.center,
                                height: 70.w,
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: AssetImage(assetPath(
                                            "grow_up_center_word_bg.png")))),
                                child: const Text(
                                  "快喊ta一起帮小Mika长大吧~",
                                  style: TextStyle(
                                      color: ColorUtil.color_DEB86E,
                                      fontSize: 14,
                                      fontFamily: FontFamily.jcytFont,
                                      fontWeight: FontWeight.w700),
                                ),
                              ),
                            )),
                        Container(
                          margin: const EdgeInsets.only(top: 21),
                          child: _buildEditWidget(),
                        ),
                        if (!state.meFixIndex
                            .contains(state.meIndex.elementAt(0)))
                          Positioned(
                              left: 100,
                              top: 50,
                              child: Draggable<int>(
                                  data: state.meIndex.elementAt(0),
                                  feedback: Image.asset(
                                    state.imgList
                                        .elementAt(state.meIndex.elementAt(0)),
                                  ),
                                  childWhenDragging: Container(),
                                  child: Image.asset(
                                    state.imgList
                                        .elementAt(state.meIndex.elementAt(0)),
                                  ),
                                  onDragStarted: () {
                                    _onDragStarted(state.meIndex.elementAt(0));
                                  })),
                        if (!state.meFixIndex
                            .contains(state.meIndex.elementAt(1)))
                          Positioned(
                              left: 130,
                              top: 80,
                              child: Draggable<int>(
                                data: state.meIndex.elementAt(1),
                                feedback: Image.asset(
                                  state.imgList
                                      .elementAt(state.meIndex.elementAt(1)),
                                ),
                                childWhenDragging: Container(),
                                child: Image.asset(state.imgList
                                    .elementAt(state.meIndex.elementAt(1))),
                                onDragStarted: () =>
                                    _onDragStarted(state.meIndex.elementAt(1)),
                              )),
                        if (!state.meFixIndex
                            .contains(state.meIndex.elementAt(2)))
                          Positioned(
                              left: 150,
                              top: 70,
                              child: Draggable<int>(
                                data: state.meIndex.elementAt(2),
                                feedback: Image.asset(
                                  state.imgList
                                      .elementAt(state.meIndex.elementAt(2)),
                                ),
                                childWhenDragging: Container(),
                                child: Image.asset(
                                  state.imgList
                                      .elementAt(state.meIndex.elementAt(2)),
                                ),
                                onDragStarted: () =>
                                    _onDragStarted(state.meIndex.elementAt(2)),
                              )),
                        Align(
                          alignment: Alignment.topCenter,
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              SizedBox(
                                width: 38.w,
                                height: 1,
                              ),
                              Image.asset(assetPath("grow_up_indicator.png")),
                              Spacer(),
                              Image.asset(assetPath("grow_up_indicator.png")),
                              SizedBox(
                                width: 38.w,
                                height: 1,
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                }),
              ),
              Stack(
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    margin: const EdgeInsets.only(
                        left: 38, right: 16, top: 16, bottom: 5),
                    padding: const EdgeInsets.only(left: 82, right: 28),
                    height: 88,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(assetPath("egg_page_tip_bg.png")),
                            fit: BoxFit.fill)),
                    child: Obx(() => Text(
                          state.tipsWord.value,
                          style: const TextStyle(
                              fontSize: 12,
                              color: ColorUtil.color_7C565B,
                              fontFamily: FontFamily.jcytFont,
                              fontWeight: FontWeight.w700),
                        )),
                  ),
                  Positioned(
                      right: 1,
                      top: 0,
                      child: Image.asset(assetPath("grow_up_tip_icon1.png"))),
                  Positioned(
                      left: 9,
                      top: 7,
                      child: Image.asset(assetPath("grow_up_tip_icon2.png")))
                ],
              )
            ],
          ),
          Positioned(
              left: 7.w,
              top: 45.w,
              child: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Container(
                  padding: EdgeInsets.all(10.w),
                  child: Image.asset(assetPath("appbar_back.png")),
                ),
              )),
          Obx(() => (state.showGuide.value)
              ? Positioned(
                  right: 100.w,
                  top: 250.w,
                  child: IgnorePointer(child: AnimationWidget(
                      duration: const Duration(milliseconds: 2000),
                          (context, animation) {
                        return AnimatedBuilder(
                            animation: animation,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, animation.value * 200.w),
                                child: Image.asset(
                                    width: 88.w,
                                    height: 82.w,
                                    fit: BoxFit.fill,
                                    assetPath("grow_finger.png")),
                              );
                            });
                      }),))
              : const SizedBox())
        ],
      ),
    );
  }

  Widget _buildPulseAnimation(AnimationController controler) {
    return AnimatedBuilder(
      animation: controler,
      builder: (context, child) {
        final value = controler.value;
        return Transform.rotate(
          angle: 2 * pi * value, // 将角度范围改为2 * pi，表示360度,
          child: child,
        );
      },
      child: GestureDetector(
        onTap: () {},
        child: Image.asset(assetPath("main_egg_light.png")),
      ),
    );
  }

  _buildEditWidget() {
    return Stack(
      alignment: Alignment.center,
      fit: StackFit.loose,
      children: [
        // Container(color: Colors.red,),
        AnimatedScale(
          scale: ((state.otherFixIndex.value.length +
                      state.meFixIndex.value.length) >=
                  6)
              ? 1
              : 0,
          duration: const Duration(milliseconds: 300),
          child: Container(
            child: ((state.otherFixIndex.value.length +
                        state.meFixIndex.value.length) >=
                    6)
                ? _buildPulseAnimation(_controller)
                : const SizedBox(),
          ),
        ),
        AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            bottom: ((state.otherFixIndex.value.length +
                        state.meFixIndex.value.length) >=
                    6)
                ? 128.w
                : 28.w,
            child: Container(
              alignment: Alignment.center,
              width: 300.w,
              height: 224.w,
              decoration: ((state.otherFixIndex.value.length +
                          state.meFixIndex.value.length) <
                      6)
                  ? BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(assetPath("grow_up_img_bg.png")),
                          fit: BoxFit.fill))
                  : const BoxDecoration(color: Colors.transparent),
              child: Stack(fit: StackFit.expand, children: [
                AnimatedOpacity(
                  opacity: ((state.otherFixIndex.value.length +
                              state.meFixIndex.value.length) >=
                          6)
                      ? 1
                      : 0,
                  duration: const Duration(milliseconds: 300),
                  child: Image.asset(state.resultImg.value),
                ),
                AnimatedOpacity(
                  opacity: ((state.otherFixIndex.value.length +
                              state.meFixIndex.value.length) >=
                          6)
                      ? 0
                      : 1,
                  duration: const Duration(milliseconds: 300),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Positioned(
                          left: 0,
                          top: 0,
                          width: 133.w,
                          child: _buildRelItem(0)),
                      Positioned(
                          left: 98.w,
                          top: 0,
                          width: 133.w,
                          child: _buildRelItem(1)),
                      Positioned(
                          right: 0,
                          top: 0,
                          width: 102.w,
                          child: _buildRelItem(2)),
                      Positioned(
                          left: 0,
                          bottom: 0,
                          width: 102.w,
                          child: _buildRelItem(3)),
                      Positioned(
                          right: 97.w,
                          bottom: 0,
                          width: 133.w,
                          child: _buildRelItem(4)),
                      Positioned(
                          right: 0,
                          bottom: 0,
                          width: 133.w,
                          child: _buildRelItem(5)),
                    ],
                  ),
                )
              ]),
            ))
      ],
    );
  }

  _buildRelItem(int index) {
    return DragTarget<int>(
      onWillAcceptWithDetails: (data) {
        return data.data == index;
      },
      onAcceptWithDetails: (data) {
        logic.onDragEnded(data.data);
      },
      builder: (context, candidateData, rejectedData) {
        return Opacity(
          opacity: (state.meFixIndex.value.contains(index) ||
                  state.otherFixIndex.value.contains(index))
              ? 1
              : 0,
          child: Image.asset(
            state.imgList.elementAt(index),
            fit: BoxFit.fill,
          ),
        );
      },
    );
  }
}
