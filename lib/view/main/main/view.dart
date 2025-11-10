import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/task_dialog.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/contact/contact_logic.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/main/main/sign/main_need_sign.dart';
import 'package:mika/view/main/other/dialog_package.dart';
import 'package:mika/view/main/other/main_egg_widget.dart';
import 'package:mika/view/main/scene.dart';
import 'package:mika/view/utils/expandable_list_widget.dart';

import '../../../constant/ColorUtil.dart';
import '../../../dialog/mika_thoughts_dialog.dart';
import '../../../main.dart';
import '../../../route/Routes.dart';
import '../../drip/drip_home_view.dart';
import '../../phone/view.dart';
import '../../utils/dash_decoration.dart';
import '../../widgets/circle_reveal_route.dart';
import '../other/main_mach_dialog.dart';
import 'illustratedGuide/illustrated_guide_dialog.dart';
import 'logic.dart';
import 'state.dart';

class MainPagePage extends StatefulWidget {
  MainPagePage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return MainPagePageState();
  }
}

///@desc 新版的装扮首页
///@user zchso
///@date 2025/3/17 16:46
class MainPagePageState extends State<MainPagePage> with RouteAware {
  MainPagePageState();

  final MainPageLogic logic = Get.put(MainPageLogic(), permanent: true);
  final MainPageState state = Get.find<MainPageLogic>().state;
  final UserManager userManager = Get.find<UserManager>();

  // 注册路由观察者（在 GetX 中需要手动绑定）
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => Stack(
            children: [
              Container(
                color: Colors.white,
              ),
              if ((userManager.rxUser?.value?.inBaby() ?? false) ||
                  (userManager.rxUser?.value?.lestBoy() ?? false))
                AnimatedOpacity(
                  opacity:
                      globalStoreData.mUserInfoState.loadSuccess.value ? 1 : 0,
                  duration: const Duration(milliseconds: 600),
                  child: _buildScene(),
                ),
              if ((userManager.rxUser?.value?.inHatch() ?? false))
                MainEggWidget(),
              if ((userManager.rxUser?.value?.fullLevel ?? -100) >= 0)
                _buildUserHead(),
              _buildLeftColumn(),
              if ((userManager.rxUser?.value?.inBind() ?? false))
                _buildBindWidget(context),
              if ((userManager.rxUser?.value?.inSign() ?? false))
                _buildSignWidget(context),
              _buildRightButtonWidget(context),
              _buildRecycleButtonWidget(context),
              _buildPlanButtonWidget(context),
              _buildIllustratedGuideButtonWidget(context),
              _buildNavButtonGroup(),
              if (globalStoreData.redPoint.canShowRedPoint.value &&
                  globalStoreData.redPoint.hasNewFurniture.value)
                AnimatedPositioned(
                  bottom: 90.w,
                  left: (!state.inEdit.value && !state.showInteraction.value)
                      ? 6.w
                      : -100.w,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: Image.asset(
                      width: 106.w,
                      height: 60.w,
                      fit: BoxFit.fill,
                      assetPath("store_new_indicator.webp")),
                ),
              if ((userManager.user?.inBind()) != true &&
                  (userManager.user?.inSign() != true))
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  right: 71,
                  top: (state.inEdit.value || state.showInteraction.value)
                      ? -100
                      : 0,
                  child: GestureDetector(
                    child: Image.asset(assetPath("main_top_img.png")),
                    onTap: () {
                      ssReportSSEEvent("home_ck",
                          parameters: {"home_ck_name": "下拉弹窗"});
                      logic.showPullDown();
                    },
                  ),
                ),
              _buildStoreWidget(),
              Positioned(
                  right: 10,
                  bottom: 260,
                  child: GestureDetector(
                    onTap: () {
                      logic.test();
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: 100,
                      height: 50,
                      color: Colors.red,
                      child: const Text("测试"),
                    ),
                  )),
            ],
          )),
    );
  }

  @override
  void didChangeDependencies() {
    routeObserver.subscribe(this, ModalRoute.of(context) as PageRoute);

    super.didChangeDependencies();
  }

  final player = AudioPlayer();

  @override
  void dispose() {
    player.dispose();
    routeObserver.unsubscribe(this);

    super.dispose();
  }

  @override
  void didPop() {
    //弹出
    logic.onPause();
    super.didPop();
  }

  @override
  void didPopNext() {
    // 当从其他页面返回到当前页面时触发
    print("首页可见:didPopNext");
    logic.onResume();
  }

  @override
  void didPush() {
    //首次进入
    logic.onResume();
    super.didPush();
  }

  @override
  void didPushNext() {
    //跳转其他页面
    logic.onPause();
    super.didPushNext();
  }

  //房间
  Widget _buildScene() {
    return SceneView();
  }

  Widget _buildBindWidget(BuildContext context) {
    return MainMachDialog();
  }

  ///首页需要签约的状态
  Widget _buildSignWidget(BuildContext context) {
    return MainNeedSign();
  }

  //底部导航条
  Widget _buildNavButtonGroup() {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      bottom: (state.inEdit.value || state.showInteraction.value) ? -95.h : 0,
      left: 0,
      right: 0,
      height: 95.h,
      child: Stack(
        children: [
          Positioned(
              top: 32,
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(30),
                        topLeft: Radius.circular(30))),
              )),
          Positioned(
              top: 12.w,
              left: 91.w,
              right: 101.w,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Stack(
                    children: [
                      textIcon("问答", iconName: "main_tab2.png",
                          clickListener: () {
                        ssReportSSEEvent("home_ck",
                            parameters: {"home_ck_name": "问答"});
                        if (logic.needInterceptClickAction()) {
                          return;
                        }
                        logic.doHttpToDayQuestionsList();
                      }),
                      Obx(() => (globalStoreData
                                  .redPoint.canShowRedPoint.value &&
                              (globalStoreData.redPoint.hasNewQuestion.value))
                          ? Positioned(
                              top: 0,
                              right: 0,
                              child: Image.asset(
                                  width: 16.w,
                                  height: 16.w,
                                  fit: BoxFit.fill,
                                  assetPath("main_red_point.png")),
                            )
                          : const SizedBox())
                    ],
                  ),
                  Stack(
                    children: [
                      textIcon("默契", iconName: "main_tab3.png",
                          clickListener: () async {
                        ssReportSSEEvent("home_ck",
                            parameters: {"home_ck_name": "默契"});
                        if (logic.needInterceptClickAction()) {
                          return;
                        }
                        Get.toNamed(Routes.tacitPage);
                      }),
                      Obx(() =>
                          (globalStoreData.redPoint.canShowRedPoint.value &&
                                  (globalStoreData.redPoint.hasNewAnswer.value))
                              ? Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Image.asset(
                                      width: 16.w,
                                      height: 16.w,
                                      fit: BoxFit.fill,
                                      assetPath("main_red_point.png")),
                                )
                              : SizedBox())
                    ],
                  ),
                  Stack(
                    children: [
                      textIcon("哔哔", iconName: "main_tab1.webp",
                          clickListener: () async {
                        ssReportSSEEvent("home_ck",
                            parameters: {"home_ck_name": "哔哔"});
                        if (logic.needInterceptClickAction()) {
                          return;
                        }
                        openChat();
                      }),
                      Obx(() => (globalStoreData
                                  .redPoint.canShowRedPoint.value &&
                              globalStoreData.redPoint.unReadChatCount.value >
                                  0)
                          ? Positioned(
                              top: 0,
                              left: 0,
                              child: IgnorePointer(
                                child: Container(
                                    alignment: Alignment.center,
                                    width: 21.w,
                                    height: 21.w,
                                    decoration: BoxDecoration(
                                        image: DecorationImage(
                                            fit: BoxFit.fill,
                                            image: AssetImage(assetPath(
                                                "chat_unread_count_bg.webp")))),
                                    child: Center(
                                      child: Text(
                                        "${globalStoreData.redPoint.unReadChatCount.value}",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12.sp),
                                      ),
                                    )),
                              ),
                            )
                          : const SizedBox())
                    ],
                  ),
                ],
              )),
          Positioned(
            left: 20.w,
            child: GestureDetector(
              child: Stack(
                children: [
                  Image.asset(
                      width: 47.w,
                      height: 64.w,
                      fit: BoxFit.fill,
                      assetPath("main_tab_phone.png")),
                  Obx(() => (globalStoreData.redPoint.canShowRedPoint.value &&
                          (((globalStoreData
                                          .offlineResult.value?.award?.count ??
                                      0) >
                                  0) ||
                              globalStoreData.redPoint.todayIsNotSign.value ||
                              !globalStoreData
                                  .redPoint.hasNewMiCircleFinish.value))
                      ? Positioned(
                          top: 0,
                          right: 0,
                          child: Image.asset(
                              width: 16.w,
                              height: 16.w,
                              fit: BoxFit.fill,
                              assetPath("main_red_point.png")),
                        )
                      : SizedBox())
                ],
              ),
              onTap: () {
                ssReportSSEEvent("home_ck", parameters: {"home_ck_name": "手机"});
                if (logic.needInterceptClickAction()) {
                  return;
                }
                Get.dialog(PhonePage(),
                        useSafeArea: false,
                        barrierColor: const Color(0x99000000))
                    .then((_) {
                  logic.freshStoreGoodRedPoint();
                });
              },
            ),
          ),
          Positioned(
            bottom: 26.h,
            left: 0,
            right: 20.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    const SizedBox(
                      height: 38,
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Text(
                      '',
                      style: TextStyle(
                          fontSize: 10.sp, color: ColorUtil.color_908585),
                    ),
                  ],
                ),
                GestureDetector(
                  child: Container(
                    key: logic.recordEnterKey,
                    width: 54.w,
                    height: 54.h,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/drip_diary_btn.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Image.asset('assets/images/drip_diary_btn_img.png'),
                  ),
                  onTap: () {
                    ssReportSSEEvent("home_ck",
                        parameters: {"home_ck_name": "点滴"});
                    if (logic.needInterceptClickAction()) {
                      return;
                    }
                    final RenderBox renderBox =
                        logic.recordEnterKey.currentContext?.findRenderObject()
                            as RenderBox;
                    final buttonPosition = renderBox.localToGlobal(Offset.zero);
                    final buttonSize = renderBox.size;
                    final center = buttonPosition +
                        Offset(buttonSize.width / 2, buttonSize.height / 2);

                    Navigator.of(context).push(CircleRevealRoute(
                      center: center,
                      child: DripHomePage(), // 每次都创建新实例
                      buttonRadius:
                          min(buttonSize.width, buttonSize.height) / 2,
                    ));
                  },
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  ///底部仓库
  Widget _buildStoreWidget() {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      bottom: state.inEdit.value
          ? (state.storeExpand.value ? 0.w : -250.w)
          : -390.w,
      // 通过bottom属性控制位置
      left: 0,
      right: 0,
      height: 390.w,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            top: 26.w,
            child: Image.asset(
              centerSlice: const Rect.fromLTRB(160, 60, 200, 70),
              assetPath("main_store_bg.png"),
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
              right: 95.w,
              child: Builder(
                  builder: (context) => GestureDetector(
                        onTap: () => logic.exitEdit(context),
                        child: Image.asset(
                            fit: BoxFit.fill,
                            assetPath("main_store_close.webp"),
                            height: 30.w,
                            width: 50.w),
                      ))),
          Positioned(
            right: 31.w,
            child: GestureDetector(
              onTap: () => logic.saveEdit(),
              child: Image.asset(assetPath("main_store_save.png"),
                  height: 30.w, width: 50.w),
            ),
          ),
          Positioned(
            ///一级分类
            top: 47.w,
            height: 30.w,
            left: 0,
            right: 0,
            child: ListView.separated(
                padding: EdgeInsets.only(left: 17.w),
                separatorBuilder: (context, index) => SizedBox(
                      width: 7.w,
                      height: 1,
                    ),
                itemCount: state.parentCatList.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final item = state.parentCatList[index];
                  return GestureDetector(
                    onTap: () => logic.parentCateSelect(item),
                    child: Container(
                      width: 64.w,
                      height: 30.w,
                      decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(15)),
                          color: item.id == state.selectParentCatID.value
                              ? const Color(0xFFF7C592)
                              : const Color(0xFFF6F3EE)),
                      alignment: Alignment.center,
                      child: Text(
                        item.name,
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF7C565B)),
                      ),
                    ),
                  );
                }),
          ),
          Positioned(
            top: 94,
            left: 14,
            right: 14,
            height: 39,
            child: Image.asset(
              assetPath("main_store_subtype_bg.png"),
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            ///二级分类
            top: 94,
            left: 17,
            right: 17,
            height: 39,
            child: ListView.separated(
                separatorBuilder: (context, index) => const SizedBox(
                      width: 2,
                    ),
                itemCount: state.catList.length + 1,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final item = index == 0 ? null : state.catList[index - 1];
                  return GestureDetector(
                      onTap: () => logic.childCateSelect(item?.id ?? 0),
                      child: Obx(() => Opacity(
                            opacity: (item?.id ?? 0) == state.selectCatID.value
                                ? 1
                                : 0.5,
                            child: Container(
                              width: 56.w,
                              height: 39.w,
                              alignment: Alignment.center,
                              child: (index == 0)
                                  ? Image.asset(assetPath(
                                      "furniture_subtype_icon_all.png"))
                                  : CachedNetworkImage(
                                      imageUrl: item?.icon ?? "",
                                      errorWidget: (c, a, tr) => Image.asset(
                                          assetPath(
                                              "furniture_subtype_icon_all.png")),
                                    ),
                            ),
                          )));
                }),
          ),
          Positioned(
            top: 150,
            left: 0,
            bottom: 0,
            right: 0,
            child: Obx(() =>
                state.furniture.isNotEmpty ? _buildPage() : _emptyStore()),
          ),
        ],
      ),
    );
  }

  Widget _emptyStore() {
    return GestureDetector(
      onTap: () {
        Get.dialog(PhonePage(),
            arguments: {"force_show_goods_page": "true"},
            useSafeArea: false,
            barrierColor: const Color(0x99000000));
      },
      child: Container(
        padding: EdgeInsets.only(top: 20.w),
        alignment: Alignment.center,
        child: Column(
          spacing: 10.w,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              assetPath("main_store_empty.png"),
            ),
            const Text(
              "什么也没有哦，快去挣鱼干给mika买家具吧～",
              style: TextStyle(
                fontSize: 11,
                color: Color(0xFF6C6058),
              ),
            ),
            SizedBox(
              height: 4.w,
            ),
            Image.asset(
              fit: BoxFit.fill,
              width: 123.w,
              height: 45.w,
              assetPath("main_store_to_goods_button.webp"),
            ),
          ],
        ),
      ),
    );
  }

  final pageCount = 8;

  ///仓库数据列表
  Widget _buildPage() {
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          padding: EdgeInsets.only(left: 16.w, right: 16.w),
          height: 166,
          child: PageView.builder(
            itemCount: state.totalPage.value,
            itemBuilder: (context, index) => Obx(() => _myStoreList(index)),
            controller: logic.pageController,
          ),
        ),
        if (state.totalPage.value > 1)
          Positioned(
              bottom: 20,
              left: 10,
              right: 10,
              height: 40.w,
              child: Stack(
                children: [
                  if (state.currentPage.value > 0)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () {
                          logic.pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.ease);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          child: Image.asset(
                              assetPath("main_store_change_page.png")),
                        ),
                      ),
                    ),
                  if (state.currentPage.value < (state.totalPage.value - 1))
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          logic.pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.ease);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          child: Image.asset(
                              assetPath("main_store_change_page_next.png")),
                        ),
                      ),
                    ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      "${state.currentPage.value + 1}/${state.totalPage.value}",
                      style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF7C565B),
                          fontWeight: FontWeight.w700),
                    ),
                  )
                ],
              ))
      ],
    );
  }

  ///家具列表
  Widget _myStoreList(int page) {
    print("创建页面");
    final list = state.furniture.sublist(
        page * pageCount, min(state.furniture.length, (page + 1) * pageCount));
    return GridView.builder(
      padding: const EdgeInsets.only(top: 0, left: 0, right: 0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final item = list.elementAt(index);
        return GestureDetector(
          onTap: () => logic.storeFurnitureClick(item),
          child: AspectRatio(
            aspectRatio: 1,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Obx(() => Container(
                      decoration: (state.inReplaceFurniture.value != null &&
                              item.id == state.inReplaceFurniture.value!.id)
                          ? DashDecoration(
                              color: const Color(0x73FDE8C3),
                              lineColor: const Color(0xFFF6BD5C),
                              strokeWidth: 1.5,
                              radius: const Radius.circular(16),
                              pointWidth: 6,
                              step: 6,
                              span: 6)
                          : BoxDecoration(
                              color: const Color(0xFFF6F3EE),
                              borderRadius: BorderRadius.circular(16),
                            ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            child: CachedNetworkImage(
                              imageUrl: item.popImg ?? "",
                            ),
                          ),
                          if (!item.justReplace())
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Container(
                                width: 19.w,
                                height: 19.w,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: const Color(0xFFFFF2DD),
                                    border: Border.all(
                                        color: Colors.white, width: 1)),
                                child: Text(
                                  textAlign: TextAlign.center,
                                  (((item.count ?? 0) - (item.usedCount)))
                                      .toString(),
                                  style: const TextStyle(
                                      color: Color(0xFF7C565B),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700),
                                ),
                              ),
                            )
                        ],
                      ),
                    ))
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRightButtonWidget(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      top: state.statusBarHeight.value + 28.h,
      right: (state.inEdit.value || state.showInteraction.value) ? -60.w : 5.w,
      child: Obx(() => Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              ExpandableListWidget(
                isExpanded: state.expandRightTools.value,
                collapsedCount: 4,
                animationDuration: const Duration(milliseconds: 300),
                children: [
                  ///设置
                  _buildRightIcon(assetPath("main_setting_icon.webp"),
                      onClick: () {
                    ssReportSSEEvent("home_ck",
                        parameters: {"home_ck_name": "设置"});
                    Get.toNamed(Routes.mine)?.then((value) {
                      if (value == 'invitation') {
                        logic.needInterceptClickAction();
                      }
                    });
                  }),
                  //任务
                  _buildRightIcon(assetPath("main_task_enter_icon.webp"),
                      showRedPoint:
                          globalStoreData.redPoint.canShowRedPoint.value &&
                              globalStoreData.redPoint.hasNewFinishTask.value,
                      onClick: () {
                    ssReportSSEEvent("home_ck",
                        parameters: {"home_ck_name": "任务"});
                    if (logic.needInterceptClickAction()) {
                      return;
                    }
                    showTaskDialog(context, onClose: () {
                      state.inEdit.value = true;
                      state.storeExpand.value = true;
                    });
                  }),

                  ///礼包
                  _buildRightIcon(assetPath("main_box_icon.webp"),
                      showRedPoint: globalStoreData
                              .redPoint.canShowRedPoint.value &&
                          (globalStoreData.redPoint.hasNewFishPack.value ||
                              globalStoreData.redPoint.hasNewStonePack.value ||
                              globalStoreData.redPoint.hasNewCouponPack.value ||
                              globalStoreData.redPoint.hasNewLottery.value ||
                              globalStoreData.redPoint.hasNewVipPack.value),
                      onClick: () {
                        ssReportSSEEvent("home_ck",
                            parameters: {"home_ck_name": "礼包"});
                    if (logic.needInterceptClickAction()) {
                      return;
                    }
                    Get.toNamed(Routes.fishStore, arguments: {"entranceName": "首页礼包"});
                  }),

                  ///装修
                  _buildRightIcon(assetPath("main_indicator_icon.webp"),
                      onClick: () {
                    ssReportSSEEvent("home_ck",
                        parameters: {"home_ck_name": "装修"});
                    ssReportSSEEvent("adorn_im");
                    logic.startDecoration();
                    logic.doHttpGetIllustratedGuideList();
                  }),

                  ///拍照
                  _buildRightIcon(assetPath("main_photo_icon.webp"),
                      onClick: () {
                        ssReportSSEEvent("home_ck",
                            parameters: {"home_ck_name": "拍照"});
                    if (logic.needInterceptClickAction()) {
                      return;
                    }
                    logic.shareDecoration();
                  }),

                  ///背包
                  _buildRightIcon(assetPath("main_package_icon.webp"),
                      onClick: () {
                        ssReportSSEEvent("home_ck",
                            parameters: {"home_ck_name": "背包"});
                    if (logic.needInterceptClickAction()) {
                      return;
                    }
                    showPackageDialog();
                  }),
                ],
              ),
              _buildExpandButton()
            ],
          )),
    );
  }

  /// 构建展开/收起按钮
  Widget _buildExpandButton() {
    return GestureDetector(
      onTap: () {
        print("切换");
        state.expandRightTools.value = !state.expandRightTools.value;
      },
      child: Container(
        color: Colors.transparent,
        padding: EdgeInsets.all(8.w),
        child: Transform.rotate(
          angle: state.expandRightTools.value ? 0 : pi,
          child: Image.asset(
              width: 15.w,
              height: 10.w,
              fit: BoxFit.fill,
              assetPath("main_right_toolbar_toggle.webp")),
        ),
      ),
    );
  }

  _buildRightIcon(
    String icon, {
    bool showRedPoint = false,
    Function? onClick,
  }) {
    return SizedBox(
      width: 51.w,
      height: 58.w,
      child: Stack(
        children: [
          Positioned(
              top: 8.w,
              bottom: 0,
              right: 5.w,
              left: 5.w,
              child: GestureDetector(
                  onTap: () {
                    onClick?.call();
                  },
                  child: Image.asset(
                      fit: BoxFit.fill, width: 41.w, height: 59.w, icon))),
          if (showRedPoint)
            Positioned(
                top: 0,
                right: 0,
                child: Image.asset(
                    width: 16.w,
                    height: 16.w,
                    fit: BoxFit.fill,
                    assetPath("main_red_point.png")))
        ],
      ),
    );
  }

  // 回收
  Widget _buildRecycleButtonWidget(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      top: state.statusBarHeight.value + 28.h,
      right: !state.inEdit.value ? -60.w : 12.w,
      child: GestureDetector(
        onTap: () {
          logic.recycleCurrentRoom(context);
        },
        child: Image.asset(assetPath("main_recycle_icon.png")),
      ),
    );
  }

  // 方案
  Widget _buildPlanButtonWidget(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      top: state.statusBarHeight.value + 28.h + 68.h,
      right: !state.inEdit.value ? -60.w : 12.w,
      child: GestureDetector(
        onTap: () {
          logic.showPlanDialog();
        },
        child: Image.asset(
          assetPath("main_plan_icon.webp"),
          width: 45.w,
          height: 55.w,
          fit: BoxFit.fill,
        ),
      ),
    );
  }

  // 图鉴
  Widget _buildIllustratedGuideButtonWidget(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      top: state.statusBarHeight.value + 28.h + 130.h,
      right: !state.inEdit.value ? -60.w : 12.w,
      child: GestureDetector(
        child: Stack(
          children: [
            Container(
              margin: EdgeInsets.only(top: 6.w),
              child: Image.asset(
                assetPath("main_illustrated_guide_icon.webp"),
                width: 45.w,
                height: 55.w,
                fit: BoxFit.fill,
              ),
            ),
            globalStoreData.hasUnReceiveBlueprint.value
                ? Positioned(
                    top: 0,
                    right: 0,
                    child: Image.asset(
                        width: 16.w,
                        height: 16.w,
                        fit: BoxFit.fill,
                        assetPath("main_red_point.png")),
                  )
                : const SizedBox(),
          ],
        ),
        onTap: () {
          showIllustratedGuideDialog().then((_){
            logic.doHttpGetIllustratedGuideList();
          });
        },
      ),
    );
  }

  Widget textIcon(String word,
      {String? iconName, double space = 2, Function()? clickListener}) {
    return GestureDetector(
      onTap: clickListener,
      behavior: HitTestBehavior.translucent,
      child: Column(
        spacing: space,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (iconName?.isNotEmpty == true)
            Image.asset(
              width: 43.w,
              height: 43.w,
              fit: BoxFit.fill,
              'assets/images/${iconName}',
            ),
          if (word.isNotEmpty)
            Text(
              word,
              style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF7C565B),
                  fontWeight: FontWeight.w700),
            )
        ],
      ),
    );
  }

  _buildOutInteraction() {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      left: (state.showInteraction.value) ? 12 : -100,
      top: state.statusBarHeight.value,
      child: GestureDetector(
        onTap: () {
          state.showInteraction.value = false;
        },
        child: Container(
          padding: EdgeInsets.all(15.w),
          color: Colors.transparent,
          child: Image.asset(assetPath("appbar_back.png")),
        ),
      ),
    );
  }

  var bottomWidgetHeight = 0.0;

  _buildUserHead() {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      left: (state.inEdit.value || state.showInteraction.value) ? -100 : 12,
      top: state.statusBarHeight.value + 28,
      height: 61.w,
      width: 90.w,
      child: GestureDetector(
        onTap: () {
          ssReportSSEEvent("home_ck", parameters: {"home_ck_name": "mika身份证"});
          if (logic.needInterceptClickAction()) {
            return;
          }
          logic.toIdCarPage();
        },
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            Positioned(
              left: 6.w,
              height: 25.w,
              right: 0,
              child: Container(
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                    color: Colors.white,
                    border:
                        Border.all(color: const Color(0xFF7C565B), width: 2),
                    borderRadius: const BorderRadius.all(Radius.circular(30))),
                child: Obx(() {
                  print("yoke:${state.yokeProgress.value}");
                  return FractionallySizedBox(
                    widthFactor: (state.yokeProgress.value == 0)
                        ? 0
                        : (0.375 + 0.625 * (state.yokeProgress.value)),
                    // 60% 父级宽度
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Container(color: const Color(0xFFF6BD5C)),
                    ),
                  );
                }),
              ),
            ),
            Obx(() => (globalStoreData.unreadFootstepNum.value > 0 ||
                    globalStoreData.unreadTalesNum.value > 0)
                ? Positioned(
                    right: 0,
                    top: 12.w,
                    child: Image.asset(
                        width: 16.w,
                        height: 16.w,
                        fit: BoxFit.fill,
                        assetPath("main_red_point.png")))
                : const SizedBox()),
            Container(
              padding: EdgeInsets.only(left: 35.w, right: 0),
              alignment: Alignment.center,
              child: const Text(
                "Mika",
                maxLines: 1,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Color(0xFF7C565B),
                    fontFamily: FontFamily.jcytFont,
                    fontWeight: FontWeight.w700,
                    fontSize: 12),
              ),
            ),
            Container(
              width: 35.w,
              height: 35.w,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF7C565B), width: 2),
                shape: BoxShape.circle,
              ),
              margin: EdgeInsets.only(left: 6.w),
              child: ClipOval(
                child: Obx(() => Image.asset(
                      state.mikaHead.value,
                      width: 35.w,
                      fit: BoxFit.cover,
                      height: 35.w,
                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox();
                      },
                    )),
              ),
            ),
            if (globalStoreData.mProperty.value?.isVip() == true)
              Positioned(
                  top: 0,
                  child: Image.asset(
                      width: 25.w,
                      height: 25.w,
                      fit: BoxFit.fill,
                      assetPath("vip_crown_img.webp")))
          ],
        ),
      ),
    );
  }

  /// 左边布局（节日、心意）
  _buildLeftColumn() {
    return Obx(() => AnimatedPositioned(
          duration: const Duration(milliseconds: 300),
          left: (state.inEdit.value || state.showInteraction.value) ? -140 : 12,
          top: state.statusBarHeight.value + 28 + 28 + 28,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCompetition(),
              _buildFestival(),
              _buildMiakRegard(),
            ],
          ),
        ));
  }

  /// 主题周赛
  _buildCompetition() {
    return Obx(() => state.competitionList.isNotEmpty
        ? Container(
            width: 138.w,
            height: 65.w,
            margin: EdgeInsets.only(top: 16.w),
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  height: 60.w,
                  child: PageView.builder(
                    itemBuilder: (context, pageIndex) {
                      return GestureDetector(
                        child: Image.network(
                          state.competitionList[pageIndex].img ?? '',
                          fit: BoxFit.cover,
                        ),
                        onTap: () {
                          logic.onClickCompetition(
                              state.competitionList[pageIndex]);
                        },
                      );
                    },
                    itemCount: state.competitionList.length,
                    onPageChanged: (index) {
                      state.competitionIndex.value = index;
                      logic.resetAutoPlayTimer();
                    },
                    controller: state.competitionPageController,
                  ),
                ),
                Positioned(
                    bottom: 0.w,
                    child: Visibility(
                      visible: state.competitionList.length > 1,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: _buildCompetitionIndicatorList(
                            state.competitionList.length),
                      ),
                    )),
                Positioned(
                  top: -4.w,
                  right: 2.w,
                  child: Visibility(
                    visible: state.competitionList[state.competitionIndex.value]
                            .isShowNew ??
                        false,
                    child: Image.asset(
                      'assets/images/competition_main_img.webp',
                      width: 38.w,
                      height: 28.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              ],
            ),
          )
        : const SizedBox());
  }

  /// 主题周赛指示器组装
  List<Widget> _buildCompetitionIndicatorList(int lenght) {
    return [for (int i = 0; i < lenght; i++) _buildCompetitionIndicator(i)];
  }

  /// 主题周赛指示器
  _buildCompetitionIndicator(int index) {
    return Container(
      width: 5.w,
      height: 5.w,
      margin: EdgeInsets.only(left: 2.w, right: 2.w),
      decoration: BoxDecoration(
          color: index == state.competitionIndex.value
              ? ColorUtil.color_F6BD5C
              : ColorUtil.color_36F6BD5C,
          borderRadius: BorderRadius.all(Radius.circular(5.w))),
    );
  }

  /// 节日
  _buildFestival() {
    return Obx(() {
      return globalStoreData.festival.value != ''
          ? GestureDetector(
              child: Container(
                margin: EdgeInsets.only(top: 8.h),
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Container(
                          width: 69.w,
                          height: 50.h,
                          margin: EdgeInsets.only(top: 16.h, left: 4.w),
                          padding: EdgeInsets.only(top: 18.h),
                          alignment: Alignment.topCenter,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/main_festival_bg.webp'),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: Text(
                            '${state.festivalName.value}纪念',
                            style: TextStyle(
                                fontSize: 12.sp,
                                color: ColorUtil.color_845D5B,
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                        Image.asset(
                          state.festivalImage.value,
                          width: 54.w,
                          height: 33.h,
                        )
                      ],
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: state.indicators,
                    )
                  ],
                ),
              ),
              onTap: () {
                logic.clickFestival();
              },
            )
          : const SizedBox();
    });
  }

  /// 心意
  _buildMiakRegard() {
    if (state.regardActivitieList.isNotEmpty) {
      // 过滤掉所有商品都已领取的活动
      final validActivities = state.regardActivitieList.where((activity) {
        if (activity.goods == null || activity.goods!.isEmpty) return false;

        final goodids = activity.goodIds ?? [];
        // 检查活动是否还有未领取的商品
        return activity.goods!
            .any((goodsItem) => !goodids.contains(goodsItem.id));
      }).toList();

      return Obx(() {
        return validActivities.isNotEmpty
            ? GestureDetector(
                child: Container(
                  width: 85.w,
                  height: 65.w,
                  padding: EdgeInsets.only(top: 8.w, right: 19.w),
                  margin: EdgeInsets.only(top: 8.w),
                  alignment: Alignment.topCenter,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/mika_regard.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Text(
                    state.countdownText.value,
                    style: TextStyle(
                        fontSize: 9.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w700),
                  ),
                ),
                onTap: () {
                  // 只显示第一个有效活动
                  ssReportSSEEvent("home_ck",
                      parameters: {"home_ck_name": "付费活动","pay_activity_name":'mika心意'});
                  showMikaThoughtsDialog([validActivities.first],
                          state.regardActivitieCountdown.value)
                      .then((value) {
                        logic.doHttpGetListRegardActivities();
                  });
                },
              )
            : const SizedBox();
      });
    } else {
      return const SizedBox();
    }
  }
}

typedef RouteCallBack = void Function();

class TestRoute with RouteAware {
  TestRoute({
    this.popNext,
    this.push,
    this.pop,
    this.pushNext,
  });

  RouteCallBack? popNext;
  RouteCallBack? push;
  RouteCallBack? pop;
  RouteCallBack? pushNext;

  void didPopNext() {
    popNext?.call();
  }

  void didPush() {
    push?.call();
  }

  void didPop() {
    pop?.call();
  }

  void didPushNext() {
    pushNext?.call();
  }
}
