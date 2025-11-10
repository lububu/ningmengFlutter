import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

import '../../../constant/ColorUtil.dart';
import '../../../dialog/marketing_submit_tutorial_bottom.dart';
import '../../../utils/text_input_limit.dart';
import 'marketing_submit_logic.dart';
import 'marketing_submit_state.dart';

/// 提交详情页
class MarketingSubmitPage extends StatelessWidget {
  MarketingSubmitPage({Key? key}) : super(key: key);

  final MarketingSubmitLogic logic = Get.put(MarketingSubmitLogic());
  final MarketingSubmitState state = Get.find<MarketingSubmitLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.topCenter,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/marketing_submit_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  MyAppBar(
                    context,
                    true,
                    title: state.item.value!.platform!,
                    rightType: 2,
                    paddingTop: MediaQuery.of(context).padding.top,
                    rightImg: 'assets/images/marketing_submit_bar_right.png',
                    onRightClick: () {
                      Get.bottomSheet(
                          isScrollControlled: true,
                          MarketingSubmitTutorialBottom(
                            imgs: state.item.value!.tutorialImgs!,
                          ));
                    },
                  ),
                  _buildInputWidget(),
                  _buildRuleLayout(),
                ],
              ),
              _buildSubmitLayout()
            ]),
      ),
    );
  }

  /// 填写作品信息布局
  Widget _buildInputWidget() {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(left: 18, right: 18, top: 80),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/marketing_submit_input_bg.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            children: [
              SizedBox(
                height: 40.h,
              ),
              Stack(
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    width: 134.w,
                    height: 10.h,
                    margin: const EdgeInsets.only(top: 15),
                    decoration: BoxDecoration(
                      color: ColorUtil.color_FFDC9E,
                      borderRadius: BorderRadius.circular(4.0),
                    ),
                  ),
                  Text(
                    '填写${state.item.value!.platform}作品信息',
                    style: TextStyle(
                        fontSize: 16.sp,
                        color: ColorUtil.color_845D5B,
                        fontWeight: FontWeight.w700),
                  )
                ],
              ),
              SizedBox(
                height: 8.h,
              ),
              Text(
                '请准确填写信息，乱填、错填都会导致审核不通过哦～',
                style: TextStyle(
                  fontSize: 11.sp,
                  color: ColorUtil.color_845D5B,
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              state.item.value!.platform == '视频号'
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '作品截图：',
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w700),
                        ),
                        Container(
                          width: 236.w,
                          height: 48.h,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/marketiing_submit_input_bg.webp'),
                              fit: BoxFit.fill,
                            ),
                          ),
                          alignment: Alignment.centerLeft,
                          padding: EdgeInsets.only(left: 20.w, bottom: 4.h),
                          child: Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    logic.selectImg(state.worksImgStr);
                                  }.myThrottle(milliseconds: 3000),
                                  child: Obx(() => Container(
                                        color: Colors.transparent,
                                        height: 48.h,
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                            state.worksImgUrl.value !=
                                                    '点击上传作品截图'
                                                ? '已上传'
                                                : state.worksImgUrl.value,
                                            style: TextStyle(
                                                fontSize: 13.sp,
                                                color: state.worksImgUrl
                                                            .value !=
                                                        '点击上传作品截图'
                                                    ? ColorUtil.color_845D5B
                                                    : ColorUtil.color_A2B9DF,
                                                fontWeight:
                                                    state.worksImgUrl.value !=
                                                            '点击上传作品截图'
                                                        ? FontWeight.w600
                                                        : FontWeight.normal)),
                                      )),
                                ),
                              ),
                              Obx(() => Visibility(
                                    visible:
                                        state.worksImgUrl.value != '点击上传作品截图',
                                    child: GestureDetector(
                                      child: Container(
                                        width: 26.w,
                                        height: 36.h,
                                        margin: EdgeInsets.only(right: 20.w),
                                        color: Colors.transparent,
                                        alignment: Alignment.centerRight,
                                        child: Image.asset(
                                          "assets/images/marketing_submit_input_clean.webp",
                                          width: 16.w,
                                          height: 16.w,
                                        ),
                                      ),
                                      onTap: () {
                                        logic
                                            .clearSubmitInfo(state.worksImgStr);
                                      },
                                    ),
                                  ))
                            ],
                          ),
                        )
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '作品链接：',
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w700),
                        ),
                        GestureDetector(
                          child: Container(
                            width: 236.w,
                            height: 48.h,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    'assets/images/marketiing_submit_input_bg.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            alignment: Alignment.centerLeft,
                            padding: EdgeInsets.only(left: 20.w, bottom: 4.h),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Obx(() => Text(
                                        state.ordinaryUrl.value.isNotEmpty
                                            ? state.ordinaryUrl.value
                                            : '点击粘贴链接',
                                        maxLines: 1,
                                        style: TextStyle(
                                          fontSize: 13.sp,
                                          color:
                                              state.ordinaryUrl.value.isNotEmpty
                                                  ? ColorUtil.color_845D5B
                                                  : ColorUtil.color_A2B9DF,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      )),
                                ),
                                Obx(() => Visibility(
                                      visible: state.ordinaryUrl.value != '',
                                      child: GestureDetector(
                                        child: Container(
                                          width: 26.w,
                                          height: 36.h,
                                          margin: EdgeInsets.only(right: 20.w),
                                          color: Colors.transparent,
                                          alignment: Alignment.centerRight,
                                          child: Image.asset(
                                            "assets/images/marketing_submit_input_clean.webp",
                                            width: 16.w,
                                            height: 16.w,
                                          ),
                                        ),
                                        onTap: () {
                                          logic.clearSubmitInfo(state.worksUrl);
                                        },
                                      ),
                                    ))
                              ],
                            ),
                          ),
                          onTap: () {
                            _showInputLayout();
                          },
                        )
                      ],
                    ),
              SizedBox(
                height: 12.h,
              ),
              state.item.value!.platform == 'QQ频道'
                  ? const SizedBox()
                  : Container(
                margin: EdgeInsets.only(bottom: 12.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '主页截图：',
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: ColorUtil.color_845D5B,
                          fontWeight: FontWeight.w700),
                    ),
                    Container(
                      width: 236.w,
                      height: 48.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                              'assets/images/marketiing_submit_input_bg.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.only(left: 20.w, bottom: 4.h),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                logic.selectImg(state.imgStr);
                              }.myThrottle(milliseconds: 3000),
                              child: Obx(() => Container(
                                color: Colors.transparent,
                                height: 48.h,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                    state.selectImgUrl.value !=
                                        '点击上传主页截图'
                                        ? '已上传'
                                        : state.selectImgUrl.value,
                                    style: TextStyle(
                                        fontSize: 13.sp,
                                        color: state.selectImgUrl
                                            .value !=
                                            '点击上传主页截图'
                                            ? ColorUtil.color_845D5B
                                            : ColorUtil.color_A2B9DF,
                                        fontWeight:
                                        state.selectImgUrl.value !=
                                            '点击上传主页截图'
                                            ? FontWeight.w600
                                            : FontWeight.normal)),
                              )),
                            ),
                          ),
                          Obx(() => Visibility(
                            visible:
                            state.selectImgUrl.value != '点击上传主页截图',
                            child: GestureDetector(
                              child: Container(
                                width: 26.w,
                                height: 36.h,
                                margin: EdgeInsets.only(right: 20.w),
                                color: Colors.transparent,
                                alignment: Alignment.centerRight,
                                child: Image.asset(
                                  "assets/images/marketing_submit_input_clean.webp",
                                  width: 16.w,
                                  height: 16.w,
                                ),
                              ),
                              onTap: () {
                                logic.clearSubmitInfo(state.imgStr);
                              },
                            ),
                          ))
                        ],
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
        Container(
          width: 166.w,
          height: 103.h,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image:
                  AssetImage('assets/images/marketing_submit_reward_bg.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 14.h,
              ),
              state.taskItem.value!.awardType == 'fish'
                  ? Image.asset(
                      'assets/images/task_yg.png',
                      width: 60.w,
                      height: 40.h,
                      fit: BoxFit.cover,
                    )
              : state.taskItem.value!.awardType ==
                  'stone'
                  ? Image.asset(
                  'assets/images/fish_store_img1.webp',
                  width: 24.w,
                  height: 24.w) : Image.network(
                      '${state.taskItem.value!.furnitureImg}',
                      width: 60.w,
                      height: 40.h,
                    ),
              Text(
                '${state.taskItem.value!.count}',
                style: TextStyle(
                    fontSize: 14.sp,
                    color: ColorUtil.color_845D5B,
                    fontWeight: FontWeight.w700),
              )
            ],
          ),
        )
      ],
    );
  }

  /// 审核规则布局
  Widget _buildRuleLayout() {
    return Container(
      margin: const EdgeInsets.only(left: 18, right: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 100.w,
            height: 30.h,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  'assets/images/markeing_label_bg.webp',
                ),
                fit: BoxFit.fill,
              ),
            ),
            alignment: Alignment.center,
            padding: const EdgeInsets.only(right: 12),
            margin: const EdgeInsets.only(top: 16, bottom: 6),
            child: Text(
              '审核规则',
              style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorUtil.color_845D5B),
            ),
          ),
          Container(
            padding: const EdgeInsets.only(right: 4, left: 4),
            child: Text(
              state.item.value!.reviewRule!,
              style:
                  TextStyle(fontSize: 11.sp, color: ColorUtil.color_60845D5B),
            ),
          )
        ],
      ),
    );
  }

  /// 底部提交布局
  Widget _buildSubmitLayout() {
    return Container(
      width: double.infinity,
      height: 164.h,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/marketing_submit_bom_bg.webp'),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        children: [
          ShakeAnimationWidget(
            ///抖动控制器
            shakeAnimationController: state.animationController,

            ///微旋转的抖动
            shakeAnimationType: ShakeAnimationType.LeftRightShake,

            ///设置不开启抖动
            isForward: false,

            ///默认为 0 无限执行
            shakeCount: 1,

            ///抖动的幅度 取值范围为[0,1]
            shakeRange: 0.2,

            ///执行抖动动画的子Widget
            child: Row(
              children: [
                GestureDetector(
                  child: Container(
                    color: Colors.transparent,
                    padding: EdgeInsets.only(left: 16.w, top: 16.h, right: 4.w),
                    child: Obx(() => Image.asset(
                          state.isKnow.value == false
                              ? 'assets/images/marketing_submit_select_n.webp'
                              : 'assets/images/marketing_submit_select_y.webp',
                          width: 20.w,
                          height: 20.w,
                          fit: BoxFit.cover,
                        )),
                  ),
                  onTap: () {
                    state.isKnow.value = !state.isKnow.value;
                  },
                ),
                Container(
                  padding: EdgeInsets.only(top: 16.h),
                  child: Text(
                    '我已知晓以上标准',
                    style: TextStyle(
                        fontSize: 12.sp, color: ColorUtil.color_845D5B),
                  ),
                )
              ],
            ),
          ),
          Obx(() => GestureDetector(
                child: Container(
                  width: 214.w,
                  height: 50.h,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(logic.canSubmit()
                          ? 'assets/images/marketing_submit_btn_bg.webp'
                          : 'assets/images/marketing_submit_btn_bg_n.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(top: 12.h),
                  child: Text(
                    '提交作品',
                    style: TextStyle(
                        fontSize: 16.sp,
                        color: ColorUtil.color_845D5B,
                        fontWeight: FontWeight.w700),
                  ),
                ),
                onTap: () {
                  logic.doHttpSubmit();
                },
              )),
          SizedBox(
            height: 16.h,
          ),
          Text(
            '提交后7个工作日内完成审核（节假日顺延）',
            style: TextStyle(fontSize: 12.sp, color: ColorUtil.color_845D5B),
          )
        ],
      ),
    );
  }

  /// 输入布局
  Widget _buildInputLayout() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30), topRight: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            // 阴影颜色
            color: ColorUtil.color_000000,
            // 扩散程度，越大阴影越粗
            spreadRadius: 0.1,
            // 模糊程度，越大阴影越模糊
            blurRadius: 4,
            // 阴影偏移，x和y方向
            offset: Offset(0, 2.6),
          ),
        ],
      ),
      padding:
          EdgeInsets.only(left: 16.w, right: 16.w, top: 22.h, bottom: 22.h),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 40.h,
              margin: EdgeInsets.only(right: 16.w),
              padding: EdgeInsets.only(left: 12.w, right: 12.w),
              decoration: BoxDecoration(
                  color: ColorUtil.color_F6F6F6,
                  borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: state.inputController,
                      focusNode: state.inputFocusNode,
                      keyboardType: TextInputType.multiline,
                      minLines: 1,
                      textInputAction: TextInputAction.done,
                      autofocus: true,
                      cursorColor: ColorUtil.color_F8CC84,
                      inputFormatters: <TextInputFormatter>[
                        LengthFormatter(300)
                      ],
                      style: TextStyle(
                          fontSize: 13.sp,
                          color: ColorUtil.color_845D5B,
                          fontWeight: FontWeight.w600),
                      decoration: InputDecoration(
                        hintText: "长按粘贴链接哟～",
                        hintStyle: TextStyle(
                          fontSize: 13.sp,
                          color: ColorUtil.color_B29791,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        isDense: true,
                      ),
                      onChanged: (value) {
                        state.inputUrl.value = value.isNotEmpty ? value : '';
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              if (state.inputUrl.value != '') {
                Get.back(result: {'str': state.inputUrl.value, 'isSub': true});
              }
            }.myThrottle(milliseconds: 3000),
            child: Obx(() => Image.asset(
                  state.inputUrl.value != ''
                      ? 'assets/images/qa_edit_up_y.png'
                      : 'assets/images/qa_edit_up_n.png',
                  width: 80.w,
                  height: 40.h,
                  fit: BoxFit.fill,
                )),
          )
        ],
      ),
    );
  }

  /// 弹出输入布局
  void _showInputLayout() {
    Get.bottomSheet(_buildInputLayout()).then((value) {
      final str = null != value ? value['str'] ?? '' : '';
      final isSub = null != value ? value['isSub'] ?? false : false;
      if (str != '') {
        state.ordinaryUrl.value = str;
      } else {
        if (state.ordinaryUrl.value.isNotEmpty) {
          if (isSub) {
            state.ordinaryUrl.value = state.ordinaryUrl.value;
          } else {
            state.inputUrl.value = state.ordinaryUrl.value;
            state.ordinaryUrl.value = state.ordinaryUrl.value;
            state.inputController.text = state.ordinaryUrl.value;
          }
        } else {
          state.inputUrl.value = '';
          state.ordinaryUrl.value = '';
          state.inputController.text = '';
        }
      }
    });
  }
}
