import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';

import '../../../../../core/widget/appbar/my_appbar.dart';
import '../../../../../route/Routes.dart';
import 'what_the_doodle_select_num_logic.dart';
import 'what_the_doodle_select_num_state.dart';

/// 你画我猜-出题-选择数量
class WhatTheDoodleSelectNumPage extends StatelessWidget {
  WhatTheDoodleSelectNumPage({Key? key}) : super(key: key);

  final WhatTheDoodleSelectNumLogic logic =
      Get.put(WhatTheDoodleSelectNumLogic());
  final WhatTheDoodleSelectNumState state =
      Get.find<WhatTheDoodleSelectNumLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/gird_bg.webp'),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Column(
            children: [
              MyAppBar(
                context,
                false,
                titleImg: 'assets/images/tacit_appbar_draw_img.png',
                rightType: 2,
                paddingTop: MediaQuery.of(context).padding.top,
              ),
              topTitleWidget(),
              buildSelectNum(),
              buildSetButton(),
            ],
          )
        ],
      ),
    );
  }

  /// 顶部标题文案
  Widget topTitleWidget() {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        Container(
          width: 310.w,
          height: 92.h,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/wtd_set_img1.png'),
              fit: BoxFit.fill,
            ),
          ),
          alignment: Alignment.center,
          padding: EdgeInsets.only(bottom: 12.h),
          child: Text(
            '请选择出题的数量',
            style: TextStyle(
                fontSize: 15.sp,
                color: ColorUtil.color_845D5B,
                fontWeight: FontWeight.w700),
          ),
        ),
        Image.asset('assets/images/wtd_set_img2.png')
      ],
    );
  }

  /// 选择出题数量
  Widget buildSelectNum() {
    return Expanded(
      child: Container(
        padding:
            EdgeInsets.only(left: 50.w, right: 50.w, top: 20.h, bottom: 20.h),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/wtd_set_img3.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 284.w,
              height: 354.h,
              margin: EdgeInsets.only(top: 56.h),
              child: MediaQuery.removePadding(
                context: Get.context!,
                removeTop: true,
              child: ListView.builder(
                physics: const NeverScrollableScrollPhysics(),

                itemBuilder: (context, index) {
                  return GestureDetector(
                    child: Stack(
                      children: [
                        Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.identity()
                              ..scale(index % 2 == 1 ? -1.0 : 1.0, 1.0),
                            child: Obx(
                                  () => Container(
                                width: double.infinity,
                                height: 67.h,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(state.selectNum.value ==
                                        state.questionNumber[index]
                                        ? 'assets/images/slices_y.png'
                                        : 'assets/images/slices_n.png'),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                alignment: Alignment.center,
                              ),
                            )),
                        Container(
                          width: double.infinity,
                          height: 67.h,
                          alignment: Alignment.center,
                          padding: const EdgeInsets.only(left: 12, right: 12),
                          child: Text(
                            '${state.questionNumber[index]}',
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: ColorUtil.color_7D565B,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'pingfangFont',
                            ),
                          ),
                        )
                      ],
                    ),
                    onTap: () {
                      logic.selectNum(index);
                    },
                  );
                },
                itemCount: state.questionNumber.length,
              ),
              )
            )
          ],
        ),
      ),
    );
  }

  /// 出题按钮
  Widget buildSetButton() {
    return GestureDetector(
      child: Container(
        width: double.infinity,
        height: 56.h,
        margin: const EdgeInsets.only(left: 48, right: 48, bottom: 20),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/jc_yes.webp'),
            fit: BoxFit.fill,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          '确认出题',
          style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: ColorUtil.color_7C565B),
        ),
      ),
      onTap: (){
        Get.toNamed(Routes.whatTheDoodleSetPage, parameters: {"num":"${state.selectNum.value}"});
      },
    );
  }
}
