import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:screenshot/screenshot.dart';

import '../../../constant/ColorUtil.dart';
import '../../../utils/text_input_limit.dart';
import 'brain_sprint_logic.dart';
import 'brain_sprint_state.dart';

/// 脑力全开
class BrainSprintPage extends StatelessWidget {
  BrainSprintPage({Key? key}) : super(key: key);

  final BrainSprintLogic logic = Get.put(BrainSprintLogic());
  final BrainSprintState state = Get.find<BrainSprintLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/day_qa_bg1.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              children: [
                _buildAppBar(),
                Screenshot(
                  controller: state.screenshotController,
                  child: Stack(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 11, bottom: 26),
                        child: Column(
                          children: [
                            Container(
                              width: 294.w,
                              height: 370.h,
                              padding: EdgeInsets.all(26.w),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image:
                                  AssetImage('assets/images/brain_sprint_bg1.webp'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(17),
                                      child: Obx(() => null != state.gameBean.value ? Image.network(state.gameBean.value!.img!,
                                        fit: BoxFit.fill,
                                      ) : Container()),
                                    ),
                                  ),
                                  SizedBox(height: 12.h,),
                                  Obx(() => Text(
                                    null != state.gameBean.value ? state.gameBean.value!.tip! : '',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: ColorUtil.color_7C565B,
                                      fontSize: 11.sp,
                                    ),
                                  ))
                                ],
                              ),
                            ),
                            SizedBox(height: 172.h,)
                          ],
                        ),
                      ),
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Column(
                            children: [
                              Container(
                                width: 294.w,
                                height: 112.h,
                                margin: EdgeInsets.only(top: 380.h,),
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image:
                                    AssetImage('assets/images/brain_sprint_bg2.webp'),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                child: Stack(
                                  alignment: Alignment.topCenter,
                                  children: [
                                    Column(
                                      children: [
                                        SizedBox(height: 20.h,),
                                        Obx(() => Visibility(
                                          visible: state.isShowElement.value,
                                          maintainAnimation: true,
                                          maintainSize: true,
                                          maintainState: true,
                                          child: Text(
                                            '${null != state.gameBean.value ? state.gameBean.value!.answerNum : ''}/${state.answerNum}',
                                            style: TextStyle(
                                                fontSize: 12.sp,
                                                color: ColorUtil.color_D0AE5F,
                                                fontWeight: FontWeight.w700
                                            ),
                                          ),
                                        )),
                                        GestureDetector(
                                          child: Container(
                                            width: 240.w,
                                            height: 42.h,
                                            margin: EdgeInsets.only(top: 2.h),
                                            alignment: Alignment.center,
                                            decoration: const BoxDecoration(
                                              image: DecorationImage(
                                                image:
                                                AssetImage('assets/images/brain_sprint_input_bg.webp'),
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                            child: Obx(() => Text(
                                              state.ordinaryAnswer.value,
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 14.sp,
                                                color: ColorUtil.color_845D5B,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            )),
                                          ),
                                          onTap: (){
                                            _showInputLayout();
                                          },
                                        )
                                      ],
                                    ),
                                    Obx(() => Visibility(
                                      visible: state.isSubmit.value &&
                                          state.answerType.value != 0,
                                      child: Container(
                                        width: double.infinity,
                                        margin: EdgeInsets.all(16.w),
                                        decoration: BoxDecoration(
                                          color: state.answerType.value == 2
                                              ? ColorUtil.color_0293D9F45
                                              : ColorUtil.color_029EF3A17,
                                          borderRadius:
                                          const BorderRadius.all(
                                              Radius.circular(15)),
                                        ),
                                        child: Image.asset(
                                          state.answerType.value == 2
                                              ? 'assets/images/game_zq.png'
                                              : 'assets/images/game_cw.png',
                                        ),
                                      ),
                                    ))
                                  ],
                                ),
                              ),
                              Container(
                                width: 294.w,
                                height: 59.h,
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image:
                                    AssetImage('assets/images/brain_sprint_bg3.webp'),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              )
                            ],
                          ),
                          Positioned(
                            bottom: 162.h,
                            child: Image.asset(
                              'assets/images/brain_sprint_img1.webp',
                              width: 210.w,
                              height: 18.h,
                              fit: BoxFit.fill,
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                _buildBottom(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// AppBar
  Widget _buildAppBar() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: state.statusBarHeight.value),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            child: Container(
              width: 60.w,
              height: 44.h,
              color: Colors.transparent,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 18, right: 18),
              child: Image.asset(
                'assets/images/appbar_back.png',
              ),
            ),
            onTap: () {
              Get.back();
            },
          ),
          Container(
            width: 193.w,
            height: 67.h,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/brain_sprint_title_img.webp'),
                fit: BoxFit.fill,
              ),
            ),
          ),
          SizedBox(
            width: 60.w,
          )
        ],
      ),
    );
  }

  /// 底部提示和分享布局
  Widget _buildBottom() {
    return Row(
      children: [
        Expanded(
          child: Obx(() => Visibility(
            visible: state.isAtLeastOnce.value,
            maintainAnimation: true,
            maintainSize: true,
            maintainState: true,
            child: GestureDetector(
              child: Container(
                margin: EdgeInsets.only(left: 12.w, right: 18.w),
                child: Row(
                  children: [
                    Image.asset(logic.getMikaImg()),
                    Container(
                      width: 175.w,
                      height: 74.h,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(left: 16),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                              'assets/images/game_answer_tip_bg.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Text(
                        '贿赂我，给你小抄',
                        style: TextStyle(
                            fontSize: 15.sp,
                            color: ColorUtil.color_845D5B,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
              onTap: () {
                logic.onClickHint();
              },
            ),
          )),
        ),
        GestureDetector(
            child: Image.asset(
              'assets/images/game_sos.webp',
              width: 62.w,
              height: 60.h,
              fit: BoxFit.fill,
            ),
            onTap: () {
              logic.onClickShare();
            }),
        SizedBox(
          width: 10.w,
        )
      ],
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
                      inputFormatters: <TextInputFormatter>[LengthFormatter(8)],
                      style: TextStyle(
                          fontSize: 13.sp,
                          color: ColorUtil.color_845D5B,
                          fontWeight: FontWeight.w600),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        isDense: true,
                      ),
                      onChanged: (value) {
                        state.inputAnswer.value = value.isNotEmpty ? value : '';
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              if (state.inputAnswer.value != '') {
                Get.back(result: {'str': state.inputAnswer.value, 'isSub': true});
                logic.submitAnswer();
              }
            }.myThrottle(milliseconds: 3000),
            child: Obx(() => Image.asset(
              state.inputAnswer.value != ''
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
        state.ordinaryAnswer.value = str;
      } else {
        if (state.ordinaryAnswer.value.isNotEmpty) {
          if (isSub) {
            state.ordinaryAnswer.value = state.ordinaryAnswer.value;
          } else {
            state.inputAnswer.value = state.ordinaryAnswer.value;
            state.ordinaryAnswer.value = state.ordinaryAnswer.value;
            state.inputController.text = state.ordinaryAnswer.value;
          }
        } else {
          state.inputAnswer.value = '';
          state.ordinaryAnswer.value = '';
          state.inputController.text = '';
        }
      }
    });
  }
}
