import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../constant/ColorUtil.dart';
import '../../../dialog/blueprint_buy_bottom.dart';
import '../../../dialog/blueprint_rule_bottom.dart';
import '../../../main.dart';
import '../../../utils/utils.dart';
import '../widget/puy_instructions_widget.dart';
import 'blueprint_page_logic.dart';
import 'blueprint_page_state.dart';

class BlueprintPagePage extends StatelessWidget {
  BlueprintPagePage({Key? key}) : super(key: key);

  final BlueprintPageLogic logic = Get.put(BlueprintPageLogic());
  final BlueprintPageState state = Get.find<BlueprintPageLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          child: Column(
            children: [
              _buildTop(),
              _buildCenter(),
              _buildBtm(),
              Obx(() => PuyInstructionsWidget(text: globalStoreData.globalConfig.value?.blueprintPagePuyInstructions ?? '',)),
              SizedBox(height: 100.w,)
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

  /// 顶部布局
  _buildTop() {
    return Container(
      height: 74.h,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/task_top_img.png'),
          fit: BoxFit.fill,
        ),
      ),
      alignment: Alignment.bottomLeft,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          GestureDetector(
            child: Container(
              color: Colors.transparent,
              padding: EdgeInsets.only(right: 26.w, top: 12.w, left: 100.w),
              child: Image.asset(
                'assets/images/blueprint_page_explain.webp',
                width: 19.w,
                height: 19.w,
                fit: BoxFit.fill,
              ),
            ),
            onTap: (){
              showBlueprintRuleBottom();
            },
          )
        ],
      ),
    );
  }

  /// 中间布局
  _buildCenter() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(left: 41.w, right: 30.w),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/task_content_img.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/images/blueprint_page_time.webp',
                    width: 21.w,
                    height: 21.w,
                    fit: BoxFit.fill,
                  ),
                  SizedBox(
                    width: 6.w,
                  ),
                  Obx(() => Text(
                    state.countdownText.value,
                    style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_7C565B),
                  ))
                ],
              ),
              GestureDetector(
                child: Row(
                  children: [
                    Image.asset(
                      'assets/images/blueprint_page_xx_left.webp',
                      width: 20.w,
                      height: 22.w,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(
                      width: 4.w,
                    ),
                    Obx(() => Text(
                      state.currentActivityGoodBean.value != null ? '${state.currentActivityGoodBean.value!.activity!.name}专题' : '',
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16.sp,
                          fontFamily: "jnbbhFont",
                          color: ColorUtil.color_7C565B),
                    )),
                    SizedBox(
                      width: 4.w,
                    ),
                    Image.asset(
                      'assets/images/blueprint_page_xx_right.webp',
                      width: 15.w,
                      height: 15.w,
                      fit: BoxFit.fill,
                    ),
                  ],
                ),
                onTap: (){
                  showBlueprintRuleBottom();
                },
              )
            ],
          ),
          Obx(() => state.currentActivityGoodBean.value != null ? Container(
            margin: EdgeInsets.only(top: 16.w),
            width: double.infinity,
            child: GridView.builder(
              shrinkWrap: true,
              itemCount: state.currentActivityGoodBean.value!.items!.length,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 10,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) {
                return GestureDetector(
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Container(
                        width: double.infinity,
                        margin: EdgeInsets.only(right: 6.w),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/images/diamond_to_fish_dialog_bg3.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Stack(
                          alignment: Alignment.topCenter,
                          children: [
                            Column(
                              children: [
                                SizedBox(height: 12.w,),
                                Obx(() => state.rotateAnimationControllerList.isNotEmpty ? AnimatedBuilder(
                                  animation: state.rotateAnimationControllerList[index],
                                  builder: (context, child) {
                                    final value = state.rotateAnimationControllerList[index].value;
                                    return Transform.rotate(
                                      angle: 2 *
                                          pi *
                                          value, // 将角度范围改为2 * pi，表示360度,
                                      child: child,
                                    );
                                  },
                                  child: Image.asset(
                                    'assets/images/diamond_to_fish_dialog_bg4.webp',
                                    width: 132.w,
                                    height: 119.w,
                                  ),
                                ): SizedBox())
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    SizedBox(height: 8.w,),
                                    Text(
                                      '${state.currentActivityGoodBean.value!.activity!.name}',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14.sp,
                                          fontFamily: "jnbbhFont",
                                          color: ColorUtil.color_7C565B),
                                    ),
                                    Text(
                                      '${state.currentActivityGoodBean.value!.items![index].name}',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 10.sp,
                                          color: ColorUtil.color_7C565B),
                                    ),
                                  ],
                                ),
                                Container(
                                  margin: EdgeInsets.only(bottom: 8.w),
                                  child: Text(
                                    _getBuyText(index),
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: ColorUtil.color_7C565B,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: 'pingfangFont',
                                    ),
                                  ),
                                )
                              ],
                            ),
                            Positioned(
                              top: 30.w,
                              child: Column(
                                children: [
                                  Image.network(
                                    '${state.currentActivityGoodBean.value!.items![index].img}',
                                    fit: BoxFit.contain,
                                    width: 90.w,
                                    height: 90.w,
                                  ),
                                  Text(
                                    _getLimitText(index),
                                    style: TextStyle(
                                      fontSize: 9.sp,
                                      color: ColorUtil.color_AA7F32,
                                    ),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      _getLimitDot(index),
                      _getDiscount(index),
                      state.currentActivityGoodBean.value!.items![index].isShowOverlay == true ? Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: ColorUtil.color_50ffffff,
                            borderRadius: BorderRadius.circular(16.w),
                          )
                      ): const SizedBox(),
                    ],
                  ),
                  onTap: () {
                    logic.itemClick(index);
                  },
                );
              },
            ),
          ) : const SizedBox())
        ],
      ),
    );
  }

  /// 底部布局
  _buildBtm() {
    return Container(
      height: 74.h,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/task_btm_img.webp'),
          fit: BoxFit.fill,
        ),
      ),
    );
  }

  /// 每日限购文案
  String _getLimitText(int index){
    String str = "";
    if(state.currentActivityGoodBean.value!.items![index].price == 0){
      if((state.currentActivityGoodBean.value?.hasTaken) ?? false){
        str = '每日限购1/1次';
      }else{
        str = '每日限购0/1次';
      }
    }else{
      str = state.currentActivityGoodBean.value!.items![index].limitNum == 0 ? '' :'每周限购${state.currentActivityGoodBean.value!.items![index].payCount}/'
          '${state.currentActivityGoodBean.value!.items![index].limitNum}次';
    }
    return str;
  }

  /// 购买文案
  String _getBuyText(int index){
    String text = "";
    if(state.currentActivityGoodBean.value!.items![index].price != 0){
      final payCount = state.currentActivityGoodBean.value!.items![index].payCount!;
      final limitNum = state.currentActivityGoodBean.value!.items![index].limitNum!;
      if(limitNum == 0 || payCount < limitNum){
        text = '¥${state.currentActivityGoodBean.value!.items![index].price!}';
      }else{
        text = '下周再来';
      }
    }else {
      if((state.currentActivityGoodBean.value?.hasTaken) ?? false){
        text = '明日再来';
      }else{
        text = '免费领取';
      }
    }
    return text;
  }

  /// 免费领取小红点
  Widget _getLimitDot(int index) {
    Widget dot = const SizedBox();
    if (state.currentActivityGoodBean.value!.items![index].price == 0 && !(state.currentActivityGoodBean.value?.hasTaken ?? false)) {
      dot = Positioned(
        right: 5.w,
        child: Image.asset(
          assetPath("fish_page_img2.webp"),
          width: 13.w,
          height: 13.w,
          fit: BoxFit.fill,
        ),
      );
    }
    return dot;
  }

  /// 折扣
  Widget _getDiscount(int index){
    Widget discount = const SizedBox();
    if(state.currentActivityGoodBean.value!.items![index].price != 0 && state.currentActivityGoodBean.value!.items![index].discounTxt != null){
      discount = Positioned(
        right: 0,
        child: Container(
          width: 32.w,
          height: 24.w,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                  'assets/images/diamond_to_fish_dialog_discount_bg.webp'),
              fit: BoxFit.fill,
            ),
          ),
          padding: EdgeInsets.only(top: 3.w),
          alignment: Alignment.topCenter,
          child: Text(
            '${state.currentActivityGoodBean.value!.items![index].discounTxt}',
            style: TextStyle(
              fontSize: 9.sp,
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontFamily: 'jnbbhFont',
            ),
          ),
        ),
      );
    }
    return discount;
  }
}
