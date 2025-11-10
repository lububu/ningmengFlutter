import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/main.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/fish_store/vipPage/vip_page_view.dart';
import 'package:path/path.dart';

import '../../dialog/public_dialog.dart';
import 'blueprintPage/blueprint_page_view.dart';
import 'diamondPage/diamond_page_view.dart';
import 'fishPage/fish_page_view.dart';
import 'logic.dart';
import 'state.dart';

///鱼干商店
class FishStorePage extends StatelessWidget {
  FishStorePage({Key? key}) : super(key: key);

  final FishStoreLogic logic = Get.put(FishStoreLogic());
  final FishStoreState state = Get.find<FishStoreLogic>().state;
  final UserManager userManager = Get.find<UserManager>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/gird_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [
            _buildTitleBar(context),
            _buildTableWidget(),
            _buildPage()
          ],
        ),
      ),
    );
  }

  /// 标题栏
  _buildTitleBar(BuildContext context) {
    return Container(
      width: double.infinity,
      height: state.statusBarHeight.value + 46.w,
      padding:
          EdgeInsets.only(top: MediaQuery.of(context).padding.top, right: 18.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 返回
          GestureDetector(
            child: Container(
              height: 44.w,
              color: Colors.transparent,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 18, right: 18),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/back_img.png',
                  )
                ],
              ),
            ),
            onTap: () {
              Get.back();
            },
          ),
          Row(
            children: [
              // 图纸数量、小鱼干数量
              Obx(() => state.pageIndex.value == 2
                  ? Container(
                      height: 28.w,
                      constraints: BoxConstraints(
                        minWidth: 92.w,
                      ),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image:
                              AssetImage('assets/images/fish_store_bg1.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      padding: EdgeInsets.only(left: 10.w, right: 10.w),
                      margin: EdgeInsets.only(left: 10.w),
                      child: Row(
                        children: [
                          Container(
                            width: 25.w,
                            height: 25.w,
                            padding: EdgeInsets.all(2.w),
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    'assets/images/fish_store_bg2.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            child: Obx(() => state.blueprintImg.value != '' ? Image.network(
                              state.blueprintImg.value,
                              width: 20.w,
                              height: 20.w,
                              fit: BoxFit.fill,
                            ) : Container()),
                          ),
                          Obx(() => Text(
                            '：${state.blueprintCount.value}',
                            style: TextStyle(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w700,
                                color: Colors.white),
                          ))
                        ],
                      ),
                    )
                  : Container(
                      height: 28.w,
                      constraints: BoxConstraints(
                        minWidth: 92.w,
                      ),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image:
                              AssetImage('assets/images/fish_store_bg1.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      padding: EdgeInsets.only(left: 10.w, right: 10.w),
                      child: Row(
                        children: [
                          Container(
                            width: 25.w,
                            height: 25.w,
                            padding: EdgeInsets.only(
                                left: 2.w, right: 2.w, top: 2.w, bottom: 4.w),
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    'assets/images/fish_store_bg2.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            child: Image.asset(
                              'assets/images/fish_store_img2.webp',
                              width: 20.w,
                              height: 20.w,
                              fit: BoxFit.fill,
                            ),
                          ),
                          Obx(() => Text(
                            '：${globalStoreData.fishCount.value}',
                            style: TextStyle(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w700,
                                color: Colors.white),
                          ))
                        ],
                      ),
                    )),

              // 钻石数量
              Container(
                height: 28.w,
                constraints: BoxConstraints(
                  minWidth: 92.w,
                ),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/fish_store_bg1.webp'),
                    fit: BoxFit.fill,
                  ),
                ),
                padding: EdgeInsets.only(left: 10.w, right: 10.w),
                margin: EdgeInsets.only(left: 10.w),
                child: Row(
                  children: [
                    Container(
                      width: 25.w,
                      height: 25.w,
                      padding: EdgeInsets.all(2.w),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image:
                              AssetImage('assets/images/fish_store_bg2.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Image.asset(
                        'assets/images/fish_store_img1.webp',
                        width: 20.w,
                        height: 20.w,
                        fit: BoxFit.fill,
                      ),
                    ),
                    Obx(() => Text(
                      '：${globalStoreData.mProperty.value?.stones ?? 0}',
                      style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white),
                    ))
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  /// tab切换卡
  _buildTableWidget() {
    return Container(
      height: 50.w,
      margin: EdgeInsets.only(left: 6.w, right: 6.w),
      child: Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                child: Container(
                  width: 90.w,
                  color: Colors.transparent,
                  padding: EdgeInsets.only(top: 14.h, bottom: 10.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Visibility(
                            visible: state.pageIndex.value == 0,
                            child: Image.asset(
                              'assets/images/tacit_line_img.png',
                              width: 47.w,
                              height: 16.w,
                              fit: BoxFit.fill,
                            ),
                          ),
                          Text(
                            '鱼干',
                            style: TextStyle(
                                fontSize:
                                    state.pageIndex.value == 0 ? 20.sp : 15.sp,
                                color: state.pageIndex.value == 0
                                    ? ColorUtil.color_7C565B
                                    : ColorUtil.color_507C565B,
                                fontWeight: state.pageIndex.value == 0
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                fontFamily: state.pageIndex.value == 0
                                    ? "jnbbhFont"
                                    : ""),
                          )
                        ],
                      ),
                      Obx(() => Visibility(
                        visible: globalStoreData.redPoint.hasNewFishPack.value,
                        child: Container(
                          width: 10.w,
                          height: 10.h,
                          margin: EdgeInsets.only(left: 2.w, top: 4.h),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/tacit_menu_red_img.png'),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ))
                    ],
                  ),
                ),
                onTap: () {
                  logic.onCheckTab(0);
                },
              ),
              GestureDetector(
                child: Container(
                  width: 90.w,
                  color: Colors.transparent,
                  padding: EdgeInsets.only(top: 14.h, bottom: 10.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Visibility(
                            visible: state.pageIndex.value == 1,
                            child: Image.asset(
                              'assets/images/tacit_line_img.png',
                              width: 47.w,
                              height: 16.w,
                              fit: BoxFit.fill,
                            ),
                          ),
                          Text(
                            '钻石',
                            style: TextStyle(
                                fontSize:
                                    state.pageIndex.value == 1 ? 18.sp : 15.sp,
                                color: state.pageIndex.value == 1
                                    ? ColorUtil.color_7C565B
                                    : ColorUtil.color_507C565B,
                                fontWeight: state.pageIndex.value == 1
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                fontFamily: state.pageIndex.value == 1
                                    ? "jnbbhFont"
                                    : ""),
                          )
                        ],
                      ),
                      Obx(() => Visibility(
                        visible: globalStoreData.redPoint.hasNewStonePack.value || globalStoreData.redPoint.hasNewLottery.value,
                        child: Container(
                          width: 10.w,
                          height: 10.h,
                          margin: EdgeInsets.only(left: 2.w, top: 4.h),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/tacit_menu_red_img.png'),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ))
                    ],
                  ),
                ),
                onTap: () {
                  logic.onCheckTab(1);
                },
              ),
              GestureDetector(
                child: Container(
                  width: 90.w,
                  color: Colors.transparent,
                  padding: EdgeInsets.only(top: 14.h, bottom: 10.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Visibility(
                            visible: state.pageIndex.value == 2,
                            child: Image.asset(
                              'assets/images/tacit_line_img.png',
                              width: 47.w,
                              height: 16.w,
                              fit: BoxFit.fill,
                            ),
                          ),
                          Text(
                            '图纸',
                            style: TextStyle(
                                fontSize:
                                    state.pageIndex.value == 2 ? 18.sp : 15.sp,
                                color: state.pageIndex.value == 2
                                    ? ColorUtil.color_7C565B
                                    : ColorUtil.color_507C565B,
                                fontWeight: state.pageIndex.value == 2
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                fontFamily: state.pageIndex.value == 2
                                    ? "jnbbhFont"
                                    : ""),
                          )
                        ],
                      ),
                      Obx(() => Visibility(
                        visible: globalStoreData.redPoint.hasNewCouponPack.value,
                        child: Container(
                          width: 10.w,
                          height: 10.h,
                          margin: EdgeInsets.only(left: 2.w, top: 4.h),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/tacit_menu_red_img.png'),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ))
                    ],
                  ),
                ),
                onTap: () {
                  logic.onCheckTab(2);
                },
              ),
              GestureDetector(
                child: Container(
                  width: 90.w,
                  color: Colors.transparent,
                  padding: EdgeInsets.only(top: 14.h, bottom: 10.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Visibility(
                            visible: state.pageIndex.value == 3,
                            child: Image.asset(
                              'assets/images/tacit_line_img.png',
                              width: 47.w,
                              height: 16.w,
                              fit: BoxFit.fill,
                            ),
                          ),
                          Text(
                            '月卡',
                            style: TextStyle(
                                fontSize:
                                    state.pageIndex.value == 3 ? 20.sp : 15.sp,
                                color: state.pageIndex.value == 3
                                    ? ColorUtil.color_7C565B
                                    : ColorUtil.color_507C565B,
                                fontWeight: state.pageIndex.value == 3
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                fontFamily: state.pageIndex.value == 3
                                    ? "jnbbhFont"
                                    : ""),
                          )
                        ],
                      ),
                      Obx(() => Visibility(
                        visible: globalStoreData.redPoint.hasNewVipPack.value,
                        child: Container(
                          width: 10.w,
                          height: 10.h,
                          margin: EdgeInsets.only(left: 2.w, top: 4.h),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/tacit_menu_red_img.png'),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ))
                    ],
                  ),
                ),
                onTap: () {
                  logic.onCheckTab(3);
                },
              )
            ],
          )),
    );
  }

  /// ViewPager
  _buildPage() {
    return Expanded(
      child: Obx(() => PageView.builder(
        controller: state.pageController,
        onPageChanged: (index) {
          logic.onCheckTab(index);
        },
        itemCount: 4,
        physics: globalStoreData.isChildWheelSpinning.value
            ? const NeverScrollableScrollPhysics()
            : null,
        itemBuilder: (BuildContext context, int index) {
          return returnLayout(index, context);
        },
      )),
    );
  }

  /// 返回对应的ViewPager布局
  Widget returnLayout(int index, BuildContext context) {
    if (index == 0) {
      return FishPagePage();
    } else if (index == 1) {
      return DiamondPagePage();
    } else if (index == 2) {
      return BlueprintPagePage();
    } else if (index == 3) {
      return VipPagePage();
    } else {
      return Container();
    }
  }

}
