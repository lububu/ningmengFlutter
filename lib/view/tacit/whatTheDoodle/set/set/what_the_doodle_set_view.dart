import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/what_the_doodle_set_dialog.dart';

import '../../../../../constant/ColorUtil.dart';
import '../../../../../core/widget/appbar/my_appbar.dart';
import '../../../../../core/widget/datetime_picker/date_format.dart';
import '../../../../../route/Routes.dart';
import 'what_the_doodle_set_logic.dart';
import 'what_the_doodle_set_state.dart';

/// 你画我猜-出题
class WhatTheDoodleSetPage extends StatelessWidget {
  WhatTheDoodleSetPage({Key? key}) : super(key: key);

  final WhatTheDoodleSetLogic logic = Get.put(WhatTheDoodleSetLogic());
  final WhatTheDoodleSetState state = Get.find<WhatTheDoodleSetLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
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
              buildSelectQuestion(),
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '请选择${state.num.value}道题',
                style: TextStyle(
                    fontSize: 15.sp,
                    color: ColorUtil.color_845D5B,
                    fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 4.h,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    child: Obx(() => Image.asset(
                      state.isAgree.value == true ? 'assets/images/wtd_set_select_y.png' : 'assets/images/wtd_set_select_n.png',
                      fit: BoxFit.fill,
                    )),
                    onTap: (){
                      logic.changeAgree();
                    },
                  ),
                  SizedBox(width: 6.h,),
                  Text(
                    '愿意让mika制作组征集使用',
                    style: TextStyle(
                        fontSize: 11.sp, color: ColorUtil.color_C19B88),
                  )
                ],
              )
            ],
          ),
        ),
        Image.asset('assets/images/wtd_set_img2.png')
      ],
    );
  }

  /// 选择题
  Widget buildSelectQuestion() {
    return Expanded(
      child: Container(
        padding:EdgeInsets.only(left: 50.w, right: 50.w, top: 82.h, bottom: 140.h),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/wtd_set_img3.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: SingleChildScrollView(child: Obx(() => GridView.builder(
          shrinkWrap: true,
          itemCount: state.pictureQuestionItems.length,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 6,
            crossAxisSpacing: 16,
            childAspectRatio: 1.75,
          ),
          itemBuilder: (context, index) {
            return Stack(
              children: [
                GestureDetector(
                  child: Container(
                    width: 120.w,
                    height: 72.h,
                    padding: EdgeInsets.only(top: 4.h, left: 35.w, right: 30.w),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(state.pictureQuestionItems[index].isSelect == true ? 'assets/images/wtd_set_bg_y.png' : 'assets/images/wtd_set_bg_n.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      state.pictureQuestionItems[index].question ?? '',
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: ColorUtil.color_7C565B
                      ),
                    ),
                  ),
                  onTap: (){
                    logic.selectQuestion(state.pictureQuestionItems[index]);
                  },
                ),
                Positioned(
                  right: 4.w,
                  top: 6.h,
                  child: GestureDetector(
                    child: Container(
                      color: Colors.transparent,
                      padding: EdgeInsets.only(right: 4.w, top: 6.h, bottom: 12.h, left: 12.w),
                      child: Image.asset('assets/images/wtd_set_edit.png', width: 15.w, height: 15.h,),
                    ),
                    onTap: (){
                      showWhatTheDoodleEditDialog(context, state.pictureQuestionItems[index],(item){
                        logic.editQuestionRefresh(item);
                      });
                    },
                  ),
                )
              ],
            );
          },
        ),)),
      ),
    );
  }

  /// 出题按钮
  Widget buildSetButton() {
    return Container(
      margin: EdgeInsets.only(left: 18.w, right: 18.w, bottom: 20.h),
      child: Row(
        children: [
          // 刷新题
          GestureDetector(
            child: Container(
              width: 56.w,
              height: 56.h,
              margin: EdgeInsets.only(right: 6.w),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/qa_set_refresh.png'),
                  fit: BoxFit.fill,
                ),
              ),
            ),
            onTap: () {
              logic.doHttpGetRandomTacitPicture(true);
            },
          ),
          SizedBox(width: 4.w,),
          // 确认出题
          Expanded(
            child: GestureDetector(
              child: Obx(() => Container(
                width: double.infinity,
                height: 56.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: const AssetImage('assets/images/jc_yes.webp'),
                    fit: BoxFit.fill,
                    colorFilter: ColorFilter.mode(Colors.white.withOpacity(
                        state.selectedCount.value == state.num.value ? 1.0 : 0.7),BlendMode.modulate
                    ),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  '确认出题',
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_7C565B.withOpacity(state.selectedCount.value == state.num.value ? 1.0 : 0.7)),
                ),
              )),
              onTap: () {
                logic.doHttpSetQuestion();
              },
            ),
          )
        ],
      ),
    );
  }
}
