import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

import '../../../constant/ColorUtil.dart';
import '../../../utils/text_input_limit.dart';
import 'create_diary_logic.dart';
import 'create_diary_state.dart';

/// 创建日记页
class CreateDiaryPage extends StatelessWidget {
  CreateDiaryPage({Key? key}) : super(key: key);

  final CreateDiaryLogic logic = Get.put(CreateDiaryLogic());
  final CreateDiaryState state = Get.find<CreateDiaryLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WillPopScope(
        onWillPop: () async {
          if (state.isSaveDiary.value) {
            return true;
          } else {
            logic.back();
            return false;
          }
        },
        child: Container(
          padding: EdgeInsets.only(top: state.statusBarHeight.value),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/gird_bg.webp'),
              fit: BoxFit.fill,
            ),
          ),
          child: SizedBox.expand(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      buildAppbarWidget(),
                      buildMyMoodWidget(),
                      buildDiaryTitle(),
                      buildDiaryContent(),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      logic.sevaDiary();
                    }.myThrottle(milliseconds: 3000),
                    child: Obx(
                      () => Stack(
                        children: [
                          Container(
                            width: 300.w,
                            height: 56.h,
                            margin: const EdgeInsets.only(top: 60, bottom: 20),
                            decoration: BoxDecoration(
                              // color: state.selectMoodStr.value == ''
                              //     ? ColorUtil.color_B5AAAA
                              //     : ColorUtil.color_F1A3C5,
                              borderRadius: BorderRadius.circular(28.h),
                              image: DecorationImage(
                                  image: AssetImage(
                                      state.selectMoodStr.value == ''
                                          ? 'assets/images/jc_not.webp'
                                          : 'assets/images/jc_yes.webp'),
                                  centerSlice:
                                      const Rect.fromLTRB(100, 0, 150, 56),
                                  fit: BoxFit.fill),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '保存日记',
                              style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w700,
                                  color: state.selectMoodStr.value == ''
                                      ? ColorUtil.color_7C565B.withAlpha(125)
                                      : ColorUtil.color_7C565B),
                            ),
                          ),
                          Positioned(
                            left: 190.w,
                            top: 12.h,
                            child: Image.asset(
                                'assets/images/login_dialog_one_bird.png'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 顶部导航栏
  Widget buildAppbarWidget() {
    return Container(
      width: double.infinity,
      height: 44.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            child: Container(
              width: 100.w,
              height: 44.h,
              color: Colors.transparent,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 18, right: 18),
              child: Image.asset(
                'assets/images/appbar_back.png',
              ),
            ),
            onTap: () {
              logic.back();
            },
          ),
          Container(
            child: Row(
              children: [
                Text(
                  state.toDay.value,
                  style: TextStyle(
                      fontSize: 20.sp,
                      color: ColorUtil.color_54342F,
                      fontWeight: FontWeight.w700),
                ),
                SizedBox(width: 8.w),
                Text(
                  state.toYearMonth.value,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: ColorUtil.color_54342F,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 100.w,
          ),
        ],
      ),
    );
  }

  /// 我的心情（可抖动）
  ShakeAnimationWidget buildMyMoodWidget() {
    return ShakeAnimationWidget(
      ///抖动控制器
      shakeAnimationController: state.moodAnimationController,

      ///微旋转的抖动
      shakeAnimationType: ShakeAnimationType.LeftRightShake,

      ///设置不开启抖动
      isForward: false,

      ///默认为 0 无限执行
      shakeCount: 1,

      ///抖动的幅度 取值范围为[0,1]
      shakeRange: 0.2,

      ///执行抖动动画的子Widget
      child: Container(
        width: double.infinity,
        // margin: const EdgeInsets.only(top: 28, left: 16, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(left: 16, top: 10),
              child: Text(
                '我的心情',
                style: TextStyle(
                    fontSize: 14.sp,
                    color: ColorUtil.color_7C565B,
                    fontWeight: FontWeight.w700),
              ),
            ),
            SizedBox(height: 14.h),
            Stack(
              children: [
                Positioned(
                  // top: 0,
                  child: Container(
                    width: 378.w,
                    height: 46.h,
                    child: Image.asset(
                      'assets/images/dariy_add_line_img.png',
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Positioned(
                  // top: 0,
                  // bottom: 0,
                  child: Container(
                    height: 110.h,
                    padding: EdgeInsets.only(
                        left: 10, right: 10, top: 12.h, bottom: 0),
                    alignment: Alignment.center,
                    child: Obx(
                      () => GridView.builder(
                        shrinkWrap: true,
                        itemCount: state.moods.value.length,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 0),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 0,
                          crossAxisSpacing: 0,
                          childAspectRatio: 0.1,
                        ),
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            child: Container(
                              alignment: Alignment.center,
                              height: 100.h,
                              width: 40.w,
                              margin: EdgeInsets.only(
                                top: state.moodTopHeight(index),
                                bottom: 0,
                              ),
                              child: Stack(
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Obx(
                                        () => Opacity(
                                          opacity: state.moods.value[index]
                                                      .isSelected ==
                                                  true
                                              ? 1.0
                                              : 0.3,
                                          child: Container(
                                            margin: EdgeInsets.only(top: 5.h),
                                            child: Image.asset(
                                                '${state.moods.value[index].imgUrl}',
                                                width: 40.w,
                                                height: 40.h),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 3.h),
                                      Obx(
                                        () => Text(
                                          '${state.moods.value[index].describe}',
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: state.moods.value[index]
                                                        .isSelected ==
                                                    true
                                                ? ColorUtil.color_54342F
                                                : ColorUtil.color_C4ACAD,
                                          ),
                                        ),
                                      ),
                                      Expanded(child: SizedBox())
                                    ],
                                  ),
                                  state.moods.value[index].isSelected == true
                                      ? Positioned(
                                          top: 0.h,
                                          left: 15.w,
                                          child: Image.asset(
                                              'assets/images/dariy_add_clip_img.png'),
                                        )
                                      : const SizedBox(),
                                ],
                              ),
                            ),
                            onTap: () {
                              logic.onClickMood(index);
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 日记标题
  Widget buildDiaryTitle() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 24, left: 16, right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '日记名称',
            style: TextStyle(
                fontSize: 14.sp,
                color: ColorUtil.color_7C565B,
                fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 14.h),
          Container(
            height: 50.h,
            padding: const EdgeInsets.only(left: 16, right: 16),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: const DecorationImage(
                image: AssetImage('assets/images/dariy_add_title_bg_img.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/dariy_title_img.png',
                ),
                SizedBox(
                  width: 8.w,
                ),
                Expanded(
                  child: TextField(
                    controller: state.titleController,
                    focusNode: state.titleFocusNode,
                    cursorColor: ColorUtil.color_F3A2CC,
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorUtil.color_54342F,
                        fontWeight: FontWeight.w600),
                    decoration: InputDecoration(
                      hintText: "给你的日记一个标题哟",
                      hintStyle: TextStyle(
                          fontSize: 14.sp,
                          color: ColorUtil.color_C4ACAD,
                          fontWeight: FontWeight.normal),
                      border: InputBorder.none,
                    ),
                    inputFormatters: <TextInputFormatter>[LengthFormatter(15)],
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        state.titleLength.value = value.characters.length;
                      } else {
                        state.titleLength.value = 0;
                      }
                    },
                  ),
                ),
                SizedBox(width: 12.w),
                Obx(() => Text(
                      '${state.titleLength.value}',
                      style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.normal,
                          decoration: TextDecoration.none,
                          color: ColorUtil.color_C4ACAD),
                    )),
                Text(
                  '/15',
                  style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.normal,
                      decoration: TextDecoration.none,
                      color: ColorUtil.color_C4ACAD),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 日记内容
  Widget buildDiaryContent() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 24, left: 16, right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '日记内容',
            style: TextStyle(
                fontSize: 14.sp,
                color: ColorUtil.color_7C565B,
                fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 14.h),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 23, 16, 23),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              // color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              image: const DecorationImage(
                image: AssetImage('assets/images/dariy_add_title_bg_img.png'),
                centerSlice: Rect.fromLTRB(0, 25, 335, 28),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              children: [
                Container(
                  constraints: BoxConstraints(minHeight: 100.h),
                  child: TextField(
                    controller: state.contentController,
                    focusNode: state.contentFocusNode,
                    keyboardType: TextInputType.multiline,
                    minLines: 1,
                    maxLines: null,
                    textInputAction: TextInputAction.done,
                    cursorColor: ColorUtil.color_F3A2CC,
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorUtil.color_54342F,
                        fontWeight: FontWeight.w600),
                    scrollPadding: EdgeInsets.zero,
                    decoration: InputDecoration(
                      hintText: "在这里写下你的日记",
                      hintStyle: TextStyle(
                          fontSize: 14.sp,
                          color: ColorUtil.color_C4ACAD,
                          fontWeight: FontWeight.normal),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                    inputFormatters: <TextInputFormatter>[
                      LengthFormatter(3000),
                      FilteringTextInputFormatter.singleLineFormatter
                    ],
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        state.contentLength.value = value.characters.length;
                      } else {
                        state.contentLength.value = 0;
                      }
                    },
                  ),
                ),
                SizedBox(
                  height: 24.h,
                ),
                Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      state.imgUrl.value.isNotEmpty
                          ? Stack(
                              children: [
                                GestureDetector(
                                  child: Container(
                                    width: 90.w,
                                    height: 90.h,
                                    decoration: BoxDecoration(
                                      color: ColorUtil.color_FFF4F2,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: ColorUtil.color_CEBEB9,
                                        width: 1.5.w,
                                      ),
                                      image: DecorationImage(
                                        image: NetworkImage(state.imgUrl.value),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  onTap: () {
                                    logic.selectImg();
                                  },
                                ),
                                Positioned(
                                    right: 0,
                                    top: 0,
                                    child: GestureDetector(
                                      child: Padding(
                                        padding: const EdgeInsets.all(6),
                                        child: Image.asset(
                                          'assets/images/diary_img_delete.png',
                                        ),
                                      ),
                                      onTap: () {
                                        logic.deleteImg();
                                      },
                                    ))
                              ],
                            )
                          : GestureDetector(
                              child: Container(
                                width: 90.w,
                                height: 90.h,
                                decoration: BoxDecoration(
                                  color: ColorUtil.color_FFF4F2,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: ColorUtil.color_CEBEB9,
                                    width: 1.5.w,
                                  ),
                                ),
                                child: Image.asset(
                                  'assets/images/dariy_add_img.png',
                                ),
                              ),
                              onTap: () {
                                logic.selectImg();
                              },
                            ),
                      Row(
                        children: [
                          Text(
                            '${state.contentLength.value}',
                            style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.normal,
                                decoration: TextDecoration.none,
                                color: ColorUtil.color_C4ACAD),
                          ),
                          Text(
                            '/3000',
                            style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.normal,
                                decoration: TextDecoration.none,
                                color: ColorUtil.color_C4ACAD),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
