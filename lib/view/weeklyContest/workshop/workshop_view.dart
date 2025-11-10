import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/utils/utils.dart';

import '../../../constant/ColorUtil.dart';
import '../../../core/widget/gain_rewards/number_bounce_counter.dart';
import '../../../dialog/vcm_all_blueprint_bottom.dart';
import '../../../dialog/vcm_make_record_bottom.dart';
import '../../../main.dart';
import '../../../route/Routes.dart';
import 'workshop_logic.dart';
import 'workshop_state.dart';

/// 主题周赛-图纸工坊
class WorkshopPage extends StatelessWidget {
  WorkshopPage({Key? key}) : super(key: key);

  final WorkshopLogic logic = Get.put(WorkshopLogic());
  final WorkshopState state = Get.find<WorkshopLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/vcm_bg.webp'),
              fit: BoxFit.fill,
            ),
          ),
          width: double.infinity,
          child: Column(
            children: [
              _buildTitleBar(context),
              SizedBox(height: 16.w),
              _buildCountDown(),
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Stack(
                        children: [
                          _buildDrawing(),
                          _buildBottomGrassImage(),
                          _buildProbability()
                        ],
                      ),
                      _buildProgress(),
                      _buildRightButton(),
                      _buildBottomButton(),
                      Positioned(
                        bottom: 65.w,
                        child: GestureDetector(
                          child: Container(
                            color: Colors.transparent,
                            margin: EdgeInsets.only(
                                left: 100.w, right: 100.w, top: 12.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '跳过动画',
                                  style: TextStyle(
                                      fontSize: 12.sp,
                                      color: ColorUtil.color_9D8F83),
                                ),
                                SizedBox(
                                  width: 4.w,
                                ),
                                Obx(() => Image.asset(
                                      state.skipAnimation.value
                                          ? 'assets/images/vcm_gongfang_select_y.webp'
                                          : 'assets/images/vcm_gongfang_select_n.webp',
                                      width: 10.w,
                                      height: 10.w,
                                      fit: BoxFit.fill,
                                    ))
                              ],
                            ),
                          ),
                          onTap: () {
                            logic.toggleAnimation();
                          },
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        _buildBottomOcclusionImage()
      ],
    );
  }

  /// 标题栏
  Widget _buildTitleBar(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 46.w,
      padding: EdgeInsets.only(right: 18.w),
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
          _buildGameCurrency()
        ],
      ),
    );
  }

  /// 收集进度
  Widget _buildProgress() {
    return Container(
      padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 4.w, bottom: 4.w),
      margin: EdgeInsets.only(top: 35.w),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.w),
          color: ColorUtil.color_5C3C2D),
      child: Obx(() => logic.getCollectedCount() !=
              (state.detailBean.value?.activity?.srTotal ?? 0) +
                  (state.detailBean.value?.activity?.ssrTotal ?? 0)
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '已收集',
                  style: TextStyle(fontSize: 11.sp, color: Colors.white),
                ),
                Text(
                  '${logic.getCollectedCount()}',
                  style:
                      TextStyle(fontSize: 11.sp, color: ColorUtil.color_F0962D),
                ),
                Text(
                  '/${(state.detailBean.value?.activity?.srTotal ?? 0) + (state.detailBean.value?.activity?.ssrTotal ?? 0)}',
                  style: TextStyle(fontSize: 11.sp, color: Colors.white),
                )
              ],
            )
          : Text(
              '已集齐',
              style: TextStyle(fontSize: 11.sp, color: Colors.white),
            )),
    );
  }

  /// 游戏币
  Widget _buildGameCurrency() {
    return Row(
      children: [
        GestureDetector(
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              Container(
                height: 32.w,
                margin: EdgeInsets.only(left: 10.w),
                padding: EdgeInsets.only(left: 40.w, right: 8.w),
                decoration: BoxDecoration(
                  color: ColorUtil.color_FFFBF5,
                  border: Border.all(
                    color: ColorUtil.color_7C565B,
                    width: 2.w, // 边框宽度
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(18)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(() => RollingText(
                          num: globalStoreData.mProperty.value?.stones ?? 0,
                        )),
                    SizedBox(
                      width: 6.w,
                    ),
                    Image.asset(
                      'assets/images/task_add.png',
                      fit: BoxFit.fill,
                    )
                  ],
                ),
              ),
              Container(
                width: 42.w,
                height: 42.w,
                decoration: BoxDecoration(
                  color: ColorUtil.color_FFFBF5,
                  border: Border.all(
                    color: ColorUtil.color_7C565B,
                    width: 2.w, // 边框宽度
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(99)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/fish_store_img1.webp',
                      width: 24.w,
                      height: 24.w,
                      fit: BoxFit.fill,
                    )
                  ],
                ),
              )
            ],
          ),
          onTap: () {
            Get.toNamed(Routes.fishStore,
                arguments: {"index": 1, "entranceName": "图纸工坊顶部"});
          },
        ),
        SizedBox(
          width: 8.w,
        ),
        GestureDetector(
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              Container(
                height: 32.w,
                margin: EdgeInsets.only(left: 10.w),
                padding: EdgeInsets.only(left: 40.w, right: 8.w),
                decoration: BoxDecoration(
                  color: ColorUtil.color_FFFBF5,
                  border: Border.all(
                    color: ColorUtil.color_7C565B,
                    width: 2.w, // 边框宽度
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(18)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(() => RollingText(
                          num: state.detailBean.value?.themeActivityUser
                                  ?.coupon ??
                              0,
                        )),
                    SizedBox(
                      width: 6.w,
                    ),
                    Image.asset(
                      'assets/images/task_add.png',
                      fit: BoxFit.fill,
                    )
                  ],
                ),
              ),
              Container(
                width: 42.w,
                height: 42.w,
                decoration: BoxDecoration(
                  color: ColorUtil.color_FFFBF5,
                  border: Border.all(
                    color: ColorUtil.color_7C565B,
                    width: 2.w, // 边框宽度
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(99)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Obx(() => state.detailBean.value != null
                        ? Image.network(
                            state.detailBean.value?.theme?.ticketImg ?? '',
                            width: 24.w,
                            height: 24.w,
                            fit: BoxFit.fill,
                          )
                        : SizedBox(
                            width: 24.w,
                            height: 24.w,
                          ))
                  ],
                ),
              )
            ],
          ),
          onTap: () {
            Get.toNamed(Routes.fishStore,
                preventDuplicates: false,
                arguments: {"index": 2, "entranceName": "图纸工坊顶部"});
          },
        )
      ],
    );
  }

  /// 倒计时
  Widget _buildCountDown() {
    return Container(
      width: double.infinity,
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.only(left: 18.w),
      child: Column(
        children: [
          Transform.rotate(
            angle: -0.2,
            child: Container(
              width: 77.w,
              height: 35.w,
              padding: EdgeInsets.only(left: 5.w),
              alignment: Alignment.centerLeft,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/vcm_xpc_bg.webp'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Obx(() => Text(
                    state.countdownText.value,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: Colors.white,
                    ),
                  )),
            ),
          )
        ],
      ),
    );
  }

  /// 底部按钮
  Widget _buildBottomButton() {
    return Obx(() => Positioned(
          bottom: 75.w,
          child: Container(
            width: 288.w,
            height: 62.w,
            margin: EdgeInsets.only(left: 46.w, right: 46.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    GestureDetector(
                      child: Container(
                        width: 123.w,
                        height: 45.w,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/images/vcm_gongfang_btn_left.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Stack(
                              alignment: Alignment.bottomCenter,
                              children: [
                                SizedBox(
                                  height: state.detailBean.value
                                              ?.themeActivityUser?.hasTaken ==
                                          false
                                      ? 28.w
                                      : 36.w,
                                  child: Column(
                                    children: [
                                      state.detailBean.value != null
                                          ? logic.getFreeMakeBtnImage() ==
                                                  'fish_store_img1'
                                              ? Image.asset(
                                                  'assets/images/fish_store_img1.webp',
                                                  width: 28.w,
                                                  height: 28.w,
                                                  fit: BoxFit.fill,
                                                )
                                              : Image.network(
                                                  state.detailBean.value?.theme
                                                          ?.ticketImg ??
                                                      '',
                                                  width: 28.w,
                                                  height: 28.w,
                                                  fit: BoxFit.fill,
                                                )
                                          : SizedBox(
                                              width: 28.w,
                                              height: 28.w,
                                            )
                                    ],
                                  ),
                                ),
                                Text(
                                  logic.getFreeMakeBtnCount() == 0
                                      ? ''
                                      : '×${logic.getFreeMakeBtnCount()}',
                                  style: TextStyle(
                                    fontSize: 11.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontFamily: FontFamily.jcytFont,
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              width: 2.w,
                            ),
                            Text(
                              logic.getFreeMakeBtnText(),
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7B4E2E,
                                  fontWeight: FontWeight.w700),
                            )
                          ],
                        ),
                      ),
                      onTap: () {
                        logic.make(0);
                      },
                    ),
                    Text(
                      state.detailBean.value?.themeActivityUser?.hasTaken ==
                              false
                          ? ''
                          : '${state.midnightCountdownText.value}后免费制作',
                      style: TextStyle(
                          fontSize: 10.sp,
                          color: ColorUtil.color_BCA49D,
                          fontFamily: FontFamily.jcytFont),
                    )
                  ],
                ),
                Column(
                  children: [
                    GestureDetector(
                        child: Container(
                            width: 123.w,
                            height: 45.w,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    'assets/images/vcm_gongfang_btn_right.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Stack(
                                  alignment: Alignment.bottomCenter,
                                  children: [
                                    SizedBox(
                                      height: 36.w,
                                      child: Column(
                                        children: [
                                          state.detailBean.value != null
                                              ? logic.getPayMakeBtnImage() ==
                                                      'fish_store_img1'
                                                  ? Image.asset(
                                                      'assets/images/fish_store_img1.webp',
                                                      width: 28.w,
                                                      height: 28.w,
                                                      fit: BoxFit.fill,
                                                    )
                                                  : Image.network(
                                                      state
                                                              .detailBean
                                                              .value
                                                              ?.theme
                                                              ?.ticketImg ??
                                                          '',
                                                      width: 28.w,
                                                      height: 28.w,
                                                      fit: BoxFit.fill,
                                                    )
                                              : SizedBox(
                                                  width: 28.w,
                                                  height: 28.w,
                                                )
                                        ],
                                      ),
                                    ),
                                    Text(
                                      '×${logic.getPayMakeBtnCount()}',
                                      style: TextStyle(
                                        fontSize: 11.sp,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontFamily: FontFamily.jcytFont,
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  width: 2.w,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      '制作',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: ColorUtil.color_7B4E2E,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      '10',
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        color: ColorUtil.color_DB632E,
                                        fontWeight: FontWeight.w800,
                                        fontFamily: "jnbbhFont",
                                      ),
                                    ),
                                    Text(
                                      '次',
                                      style: TextStyle(
                                          fontSize: 14.sp,
                                          color: ColorUtil.color_7B4E2E,
                                          fontWeight: FontWeight.w700),
                                    )
                                  ],
                                )
                              ],
                            )),
                        onTap: () {
                          logic.make(1);
                        }),
                    Text(
                      '',
                      style: TextStyle(
                          fontSize: 10.sp,
                          color: ColorUtil.color_BCA49D,
                          fontFamily: FontFamily.jcytFont),
                    )
                  ],
                )
              ],
            ),
          ),
        ));
  }

  /// 右侧按钮
  Widget _buildRightButton() {
    return Positioned(
      right: 4.w,
      top: 87.w,
      child: Column(
        children: [
          GestureDetector(
            child: Image.asset(
              'assets/images/vcm_gongfang_zztz.webp',
              width: 58.w,
              height: 58.w,
              fit: BoxFit.fill,
            ),
            onTap: () {
              showVcmMakeRecordBottom(
                  state.detailBean.value?.activity?.id ?? 0);
            },
          ),
          SizedBox(
            height: 12.w,
          ),
          GestureDetector(
            child: Image.asset(
              'assets/images/vcm_gongfang_qbtz.webp',
              width: 58.w,
              height: 58.w,
              fit: BoxFit.fill,
            ),
            onTap: () {
              showVcmAllBlueprintBottom(
                  state.detailBean.value?.activity?.id ?? 0,
                  state.detailBean.value?.activity?.name ?? '');
            },
          ),
          SizedBox(
            height: 12.w,
          ),
          GestureDetector(
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/vcm_gongfang_tylb.webp',
                  width: 58.w,
                  height: 58.w,
                  fit: BoxFit.fill,
                ),
                Positioned(
                  right: 0,
                  child: Obx(() => Visibility(
                        visible:
                            globalStoreData.redPoint.hasNewCouponPack.value,
                        child: Image.asset(
                          'assets/images/tacit_menu_red_img.png',
                          width: 10.w,
                          height: 10.w,
                          fit: BoxFit.fill,
                        ),
                      )),
                )
              ],
            ),
            onTap: () {
              Get.toNamed(Routes.fishStore,
                      arguments: {"index": 2, "entranceName": "图纸工坊体验礼包"})
                  ?.then((value) {
                logic.doHttpGetCurrentActivity();
              });
            },
          )
        ],
      ),
    );
  }

  /// 概率说明
  Widget _buildProbability() {
    return Positioned(
      bottom: 30.w,
      right: 0,
      child: Container(
          width: 128.w,
          height: 53.w,
          margin: EdgeInsets.only(left: 46.w),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/vcm_gongfang_qb.webp'),
              fit: BoxFit.fill,
            ),
          ),
          padding: EdgeInsets.only(left: 44.w),
          child: Transform.rotate(
            angle: -0.25,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Obx(() => Text(
                      '${state.detailBean.value?.themeActivityUser?.ssrCount ?? ''}',
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: ColorUtil.color_B25728,
                          fontWeight: FontWeight.w700),
                    )),
                Text(
                  '次必出',
                  style: TextStyle(
                      fontSize: 10.sp,
                      color: ColorUtil.color_B25728,
                      fontWeight: FontWeight.w700),
                ),
                Text(
                  'SSR',
                  style: TextStyle(
                      fontSize: 14.sp,
                      color: ColorUtil.color_E86824,
                      fontWeight: FontWeight.w700),
                )
              ],
            ),
          )),
    );
  }

  /// 底部青草图片
  Widget _buildBottomGrassImage() {
    return Positioned(
      bottom: 0.w,
      child: Container(
        width: 363.w,
        height: 53.w,
        padding: EdgeInsets.only(bottom: 24.w),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/vcm_gongfang_c.webp'),
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }

  /// 图纸
  Widget _buildDrawing() {
    return Obx(() => state.detailBean.value != null
        ? Container(
            height: 511.w,
            margin: EdgeInsets.only(bottom: 38.w),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                    state.detailBean.value?.activity?.detailImg ?? ''),
                fit: BoxFit.contain,
              ),
            ))
        : Container(width: 337.w, height: 511.w));
  }

  /// 底部遮挡图片
  Widget _buildBottomOcclusionImage() {
    return Positioned(
      bottom: 0,
      child: Stack(
        children: [
          Container(
            width: 375.w,
            height: 68.w,
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              'assets/images/vcm_btm_bg.webp',
              width: double.infinity,
              height: 51.w,
              fit: BoxFit.fill,
            ),
          ),
        ],
      ),
    );
  }
}
