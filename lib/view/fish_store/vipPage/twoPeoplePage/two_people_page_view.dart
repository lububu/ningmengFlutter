import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../bean/list_vip_good_bean.dart';
import '../../../../constant/ColorUtil.dart';
import '../../../../dialog/vip_buy_bottom.dart';
import '../../../../utils/keep_alive_page.dart';
import 'two_people_page_logic.dart';
import 'two_people_page_state.dart';

class TwoPeoplePagePage extends KeepAlivePage<TwoPeoplePageLogic> {
  TwoPeoplePagePage({Key? key}) : super(key: key);

  @override
  TwoPeoplePageLogic get logic => Get.put(TwoPeoplePageLogic());

  @override
  Widget buildPage(BuildContext context) {
    final state = Get.find<TwoPeoplePageLogic>().state;

    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Stack(
          children: [
            Container(
              width: 375.w,
              height: 542.w,
              margin: EdgeInsets.only(top: 400.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(100),
                    topRight: Radius.circular(100),
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12)),
                border: Border.all(
                  color: ColorUtil.color_FEDEE9,
                  width: 3.w,
                ),
              ),
              child: Container(
                padding: EdgeInsets.only(top: 70.w, left: 22.w, right: 22.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 135.w,
                          height: 170.w,
                          decoration: const BoxDecoration(
                              image: DecorationImage(
                                  fit: BoxFit.fill,
                                  image:
                                  AssetImage("assets/images/vip_sr_bg.webp"))),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Column(
                                children: [
                                  SizedBox(
                                    height: 18.w,
                                  ),
                                  AnimatedBuilder(
                                    animation: state.twoPersonsAnimationController,
                                    builder: (context, child) {
                                      final value =
                                          state.twoPersonsAnimationController.value;
                                      return Transform.rotate(
                                        angle:
                                        2 * pi * value, // 将角度范围改为2 * pi，表示360度,
                                        child: child,
                                      );
                                    },
                                    child: Image.asset(
                                      'assets/images/vip_sr_bg_xuanzhuan.webp',
                                      width: 166.w,
                                      height: 151.w,
                                    ),
                                  )
                                ],
                              ),
                              Container(
                                margin: EdgeInsets.only(top: 18.w),
                                child: Image.asset(
                                  'assets/images/vip_sr_bg_sr_img.webp',
                                  width: 79.w,
                                  height: 81.w,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 12.w),
                          child: Image.asset(
                            'assets/images/vip_sr_bg1.webp',
                            width: 135.w,
                            height: 34.w,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 175.w,
                      height: 215.w,
                      margin: EdgeInsets.only(left: 15.w),
                      child: MediaQuery.removePadding(
                        context: context,
                        removeTop: true,
                        child: ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Obx(() => GestureDetector(
                              child: Stack(
                                alignment: Alignment.topCenter,
                                children: [
                                  Container(
                                    width: 175.w,
                                    height: 29.w,
                                    margin: EdgeInsets.only(top: 6.5.w),
                                    decoration: BoxDecoration(
                                      color:
                                      state.twoPersonPrivilegeIndex.value == index
                                          ? ColorUtil.color_FBACC7
                                          : Colors.white,
                                      borderRadius:
                                      const BorderRadius.all(Radius.circular(12)),
                                      border: Border.all(
                                        color: ColorUtil.color_FEDEE9,
                                        width: 1.w,
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      state.twoPersonPrivilegeList[index],
                                      style: TextStyle(
                                        fontSize: 11.sp,
                                        color: state.twoPersonPrivilegeIndex.value ==
                                            index
                                            ? Colors.white
                                            : ColorUtil.color_7C565B,
                                      ),
                                    ),
                                  ),
                                  Obx(() => state.twoPersonPrivilegeIndex.value == index ? Container(
                                    margin: EdgeInsets.only(top: 3.w),
                                    child: Image.asset(
                                      'assets/images/vip_sr_bg_maozhua_img.webp',
                                      width: 152.w,
                                      height: 16.w,
                                      fit: BoxFit.fill,
                                    ),
                                  ) : Container()),
                                ],
                              ),
                              onTap: (){
                                logic.selectPrivilegeTwo(index);
                              },
                            ));
                          },
                          itemCount: state.twoPersonPrivilegeList.length,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              height: 214.h,
              margin: EdgeInsets.only(top: 310.w + 400.w),
              child: PageView.builder(
                itemBuilder: (context, pageIndex) {
                  return Container(
                    margin: EdgeInsets.only(left: 6.w, right: 6.w),
                    child: Image.asset(
                      state.twoPersonPrivilegeImageList[pageIndex],
                      fit: BoxFit.fill,
                    ),
                  );
                },
                itemCount: 6,
                onPageChanged: (index) {
                  logic.selectPrivilegeTwo(index);
                  logic.resetAutoPlayTimer();
                },
                controller: state.twoPersonsPageController,
              ),
            )
          ],
        ),
        Column(
          children: [
            Container(
              width: 326.w,
              height: 446.w,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.fill,
                      image:
                      AssetImage("assets/images/vip_page_sr_top_bg.webp"))),
              child: Column(
                children: [
                  // 顶部标题
                  Container(
                    width: 105.w,
                    height: 28.w,
                    margin: EdgeInsets.only(top: 34.w),
                    decoration: const BoxDecoration(
                      color: ColorUtil.color_FEE3E6,
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(24),
                          bottomRight: Radius.circular(24)), // 设置圆角
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '双人月卡',
                      style: TextStyle(
                          fontSize: 16.sp, color: ColorUtil.color_7C565B),
                    ),
                  ),

                  // 返利
                  Stack(
                    children: [
                      Container(
                        width: 170.w,
                        height: 35.h,
                        margin: EdgeInsets.only(left: 40.w, top: 14.5.w),
                        padding: EdgeInsets.only(left: 40.w),
                        decoration: const BoxDecoration(
                          color: ColorUtil.color_FFD1D6,
                          borderRadius: BorderRadius.all(Radius.circular(18)),
                        ),
                        alignment: Alignment.centerLeft,
                        child: Obx(() => Text(
                          state.vipData.value != null ? '返利${state.vipData.value?.discountTxt}!' : '',
                          style: TextStyle(
                              fontSize: 19.sp,
                              color: ColorUtil.color_7C565B,
                              fontWeight: FontWeight.w700,
                              fontFamily: "jnbbhFont"),
                        )),
                      ),
                      Image.asset(
                        'assets/images/vip_page_cz.webp',
                        width: 81.w,
                        height: 63.w,
                        fit: BoxFit.fill,
                      )
                    ],
                  ),

                  // 30天累计获得
                  Image.asset(
                    'assets/images/vip_page_month_tips.webp',
                    width: 222.w,
                    height: 21.w,
                    fit: BoxFit.fill,
                  ),

                  // 获得东西明细
                  Container(
                    margin: EdgeInsets.only(left: 20.w, right: 20.w),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/images/vip_page_img1.webp',
                          width: 108.w,
                          height: 108.w,
                          fit: BoxFit.fill,
                        ),
                        Column(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 98.w,
                                  height: 19.h,
                                  margin: EdgeInsets.only(top: 2.w),
                                  padding: EdgeInsets.only(left: 28.w),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(18)),
                                  ),
                                  alignment: Alignment.centerLeft,
                                  child: Obx(() => Text(
                                    state.vipData.value != null ? '钻石×${logic.getBuyDiamondCount() * 2  + logic.getLoginDiamondCount() * 2 * 30}' : '',
                                    style: TextStyle(
                                        fontSize: 10.sp,
                                        color: ColorUtil.color_7C565B,
                                        fontFamily: "jcytFont"),
                                  )),
                                ),
                                Container(
                                  width: 24.w,
                                  height: 24.h,
                                  decoration: const BoxDecoration(
                                    color: ColorUtil.color_FFD1D6,
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(12)),
                                  ),
                                  alignment: Alignment.center,
                                  child: Image.asset(
                                    'assets/images/fish_store_img1.webp',
                                    width: 15.w,
                                    height: 15.w,
                                    fit: BoxFit.fill,
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 6.w,
                            ),
                            Stack(
                              children: [
                                Container(
                                  width: 98.w,
                                  height: 19.h,
                                  margin: EdgeInsets.only(top: 2.w),
                                  padding: EdgeInsets.only(left: 28.w),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(18)),
                                  ),
                                  alignment: Alignment.centerLeft,
                                  child: Obx(() => Text(
                                    state.vipData.value != null ? '鱼干×${logic.getBuyFishCount() * 2 + logic.getLoginBuyFishCount() * 2 * 30}' : '',
                                    style: TextStyle(
                                        fontSize: 10.sp,
                                        color: ColorUtil.color_7C565B,
                                        fontFamily: "jcytFont"),
                                  )),
                                ),
                                Container(
                                  width: 24.w,
                                  height: 24.h,
                                  decoration: const BoxDecoration(
                                    color: ColorUtil.color_FFD1D6,
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(12)),
                                  ),
                                  alignment: Alignment.center,
                                  child: Image.asset(
                                    'assets/images/fish_store_img2.webp',
                                    width: 15.w,
                                    height: 15.w,
                                    fit: BoxFit.fill,
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 6.w,
                            ),
                            Stack(
                              children: [
                                Container(
                                  width: 98.w,
                                  height: 19.h,
                                  margin: EdgeInsets.only(top: 2.w),
                                  padding: EdgeInsets.only(left: 28.w),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(18)),
                                  ),
                                  alignment: Alignment.centerLeft,
                                  child: Obx(() => Text(
                                    state.vipData.value != null ? '免广告券×${logic.getLoginAdCouponCount() * 2 * 30}' : '',
                                    style: TextStyle(
                                        fontSize: 10.sp,
                                        color: ColorUtil.color_7C565B,
                                        fontFamily: "jcytFont"),
                                  )),
                                ),
                                Container(
                                  width: 24.w,
                                  height: 24.h,
                                  decoration: const BoxDecoration(
                                    color: ColorUtil.color_FFD1D6,
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(12)),
                                  ),
                                  alignment: Alignment.center,
                                  child: Image.asset(
                                    'assets/images/fish_store_img4.webp',
                                    width: 15.w,
                                    height: 15.w,
                                    fit: BoxFit.fill,
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                        SizedBox(
                          width: 8.w,
                        ),
                        Stack(
                          alignment: Alignment.topCenter,
                          children: [
                            Container(
                              width: 58.w,
                              height: 88.h,
                              margin: EdgeInsets.only(top: 8.w),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.all(Radius.circular(21)),
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    width: 34.w,
                                    height: 34.w,
                                    margin: EdgeInsets.only(top: 18.w),
                                    child: Column(
                                      children: [
                                        Obx(()=> state.vipData.value != null ? Image.network(
                                          logic.getBuyFurnitureImage() ,
                                          width: 28.w,
                                          height: 28.w,
                                          fit: BoxFit.contain,
                                        ): SizedBox(width: 24.w, height: 24.w,))
                                      ],
                                    ),
                                  ),
                                  Obx(() => Text(
                                    state.vipData.value != null ? '专属赠礼\n×2' : '',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 10.sp,
                                      color: ColorUtil.color_7C565B,
                                    ),
                                  ))
                                ],
                              ),
                            ),
                            Image.asset(
                              'assets/images/vip_page_bow.webp',
                              width: 28.w,
                              height: 21.w,
                              fit: BoxFit.fill,
                            )
                          ],
                        )
                      ],
                    ),
                  ),

                  // 分割线
                  Image.asset(
                    'assets/images/vip_page_img2.webp',
                    width: 245.w,
                    height: 17.w,
                    fit: BoxFit.fill,
                  ),

                  // 获得说明
                  Container(
                    margin: EdgeInsets.only(left: 30.w, right: 32.w, top: 6.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '购买后每人立即获得：',
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: ColorUtil.color_7C565B,
                          ),
                        ),
                        Row(
                          children: [
                            Image.asset(
                              'assets/images/fish_store_img1.webp',
                              width: 15.w,
                              height: 15.w,
                              fit: BoxFit.fill,
                            ),
                            Obx(() => Text(
                              state.vipData.value != null ? '×${logic.getBuyDiamondCount()}' : '',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: ColorUtil.color_7C565B,
                              ),
                            ))
                          ],
                        ),
                        SizedBox(
                          width: 8.w,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              'assets/images/fish_store_img2.webp',
                              width: 15.w,
                              height: 15.w,
                              fit: BoxFit.fill,
                            ),
                            Obx(() => Text(
                              state.vipData.value != null ? '×${logic.getBuyFishCount()}' : '',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: ColorUtil.color_7C565B,
                              ),
                            ))
                          ],
                        ),
                        SizedBox(
                          width: 8.w,
                        ),
                        Row(
                          children: [
                            Obx(() => state.vipData.value != null ? Image.network(
                              logic.getBuyFurnitureImage() ,
                              width: 15.w,
                              height: 15.w,
                              fit: BoxFit.contain,
                            ): SizedBox(width: 15.w, height: 15.w,)),
                            Obx(() => Text(
                              state.vipData.value != null ? '×${logic.getBuyFurnitureCount()}' : '',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: ColorUtil.color_7C565B,
                              ),
                            ))
                          ],
                        )
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 30.w, right: 32.w, top: 8.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '每人每日登录可获取：',
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: ColorUtil.color_7C565B,
                          ),
                        ),
                        Row(
                          children: [
                            Image.asset(
                              'assets/images/fish_store_img1.webp',
                              width: 15.w,
                              height: 15.w,
                              fit: BoxFit.fill,
                            ),
                            Obx(() => Text(
                              state.vipData.value != null ? '×${logic.getLoginDiamondCount()}' : '',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: ColorUtil.color_7C565B,
                              ),
                            ))
                          ],
                        ),
                        SizedBox(
                          width: 8.w,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              'assets/images/fish_store_img2.webp',
                              width: 15.w,
                              height: 15.w,
                              fit: BoxFit.fill,
                            ),
                            Obx(() => Text(
                              state.vipData.value != null ? '×${logic.getLoginBuyFishCount()}' : '',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: ColorUtil.color_7C565B,
                              ),
                            ))
                          ],
                        ),
                        SizedBox(
                          width: 8.w,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              'assets/images/fish_store_img4.webp',
                              width: 15.w,
                              height: 15.w,
                              fit: BoxFit.fill,
                            ),
                            Obx(() => Text(
                              state.vipData.value != null ? '×${logic.getLoginAdCouponCount()}' : '',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: ColorUtil.color_7C565B,
                              ),
                            ))
                          ],
                        )
                      ],
                    ),
                  ),

                  GestureDetector(
                    child: Container(
                      width: 175.w,
                      height: 46.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                              'assets/images/marketing_submit_tutorial_btn.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(top: 12.h),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.asset(
                            'assets/images/marketing_submit_tutorial_btn_img.webp',
                            width: 150.w,
                            height: 30.w,
                            fit: BoxFit.fill,
                          ),
                          Obx(() => Text(
                            logic.getButtonText(),
                            style: TextStyle(
                                fontSize: 20.sp, color: ColorUtil.color_7C565B, fontFamily: "pingfangFont", fontWeight: FontWeight.w600),
                          ))
                        ],
                      ),
                    ),
                    onTap: () {
                      if(logic.isVipActivated()){
                        if(!logic.isTodayRewardReceived()){
                          logic.takeDailyAward();
                        }else{
                          logic.pay();
                        }
                      }else{
                        logic.pay();
                      }
                    },
                  ),
                  Obx(() => logic.isVipActivated() ? Container(
                    width: 122.w,
                    height: 20.w,
                    margin: EdgeInsets.only(top: 8.w),
                    decoration: BoxDecoration(
                      color: ColorUtil.color_F4F4F4,
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      border: Border.all(
                        color: Colors.white,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 51.w,
                          height: 18.w,
                          decoration: const BoxDecoration(
                            color: ColorUtil.color_F8CC84,
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '已激活',
                            style: TextStyle(
                                fontSize: 11.sp,
                                color: ColorUtil.color_7C565B,
                                fontWeight: FontWeight.w600
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            alignment: Alignment.center,
                            child: Obx(() => Text(
                              '剩余：${logic.getRemainingDays()}天',
                              style: TextStyle(
                                  fontSize: 11.sp,
                                  color: ColorUtil.color_7C565B,
                                  fontWeight: FontWeight.w600
                              ),
                            )),
                          ),
                        )
                      ],
                    ),
                  ) : const SizedBox()),
                ],
              ),
            ),
          ],
        )
      ],
    );
  }
}
