import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';
import 'package:mika/view/commemorate/commemorate_widget/CommemorateItemWidget.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/view/commemorate/commemorate_add_edit_view.dart';
import 'package:mika/view/commemorate/commemorate_model_select_logic.dart';
import 'package:mika/view/commemorate/commemorate_model_select_state.dart';
import 'package:mika/view/commemorate/data/commemorate_data.dart';

///纪念日 模版选择页面
class CommemorateSelectModelPage extends StatelessWidget {
  CommemorateSelectModelPage({Key? key}) : super(key: key);

  final CommemorateSelectModelLogic logic =
      Get.put(CommemorateSelectModelLogic());
  final CommemorateSelectModelState state =
      Get.find<CommemorateSelectModelLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // color: Colors.white,
        decoration: const BoxDecoration(
          color: ColorUtil.color_fefcfd,
          image: DecorationImage(
            image: AssetImage('assets/images/gird_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        width: double.infinity,
        child: Stack(
          children: [
            // 新增的顶部装饰图片
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Image.asset(
                'assets/images/commemorate_bg_img.png',
                fit: BoxFit.fitWidth,
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: state.statusBarHeight.value + 44.h),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(15, 0, 0, 0),
                child: Wrap(
                  spacing: 15.w,
                  runSpacing: 15.w,
                  children: List.generate(
                    7,
                    (index) {
                      if (index == 0) {
                        return Container(
                          width: (375.w - 45.w) * 0.5,
                          height: (375.w - 45.w) * 0.5,
                          child: GestureDetector(
                            child: CommemorateItemWidget(
                              style: 0,
                              bgImgPath:
                                  'assets/images/commemorate_style_bg_1.png',
                              titleStr: '纪念日',
                              startRichStr: '还有',
                              centerRichStr: '12',
                              endRichStr: '天',
                              timeStr: '每年1.1',
                            ),
                            onTap: () => _itemGesClick(index),
                          ),
                        );
                      } else if (index == 1) {
                        return Container(
                          width: (375.w - 45.w) * 0.5,
                          height: (375.w - 45.w) * 0.5,
                          child: GestureDetector(
                            child: CommemorateItemWidget(
                              style: 1,
                              bgImgPath:
                                  'assets/images/commemorate_style_bg_2.png',
                              titleStr: '纪念日',
                              startRichStr: '还有',
                              centerRichStr: '12',
                              endRichStr: '天',
                              timeStr: '每年1.1',
                            ),
                            onTap: () => _itemGesClick(index),
                          ),
                        );
                      } else if (index == 2) {
                        return Container(
                          width: (375.w - 45.w) * 0.5,
                          height: (375.w - 45.w) * 0.5,
                          child: GestureDetector(
                            child: CommemorateItemWidget(
                              style: 2,
                              bgImgPath:
                                  'assets/images/commemorate_style_bg_3.png',
                              titleStr: '纪念日',
                              startRichStr: '还有',
                              centerRichStr: '12',
                              endRichStr: '天',
                              timeStr: '每年1.1',
                            ),
                            onTap: () => _itemGesClick(index),
                          ),
                        );
                      } else if (index == 3) {
                        return Container(
                          width: (375.w - 45.w) * 0.5,
                          height: (375.w - 45.w) * 0.5,
                          child: GestureDetector(
                            child: CommemorateItemWidget(
                              style: 3,
                              bgImgPath:
                                  'assets/images/commemorate_style_bg_4.png',
                              titleStr: '纪念日',
                              startRichStr: '还有',
                              centerRichStr: '12',
                              endRichStr: '天',
                              timeStr: '每年1.1',
                            ),
                            onTap: () => _itemGesClick(index),
                          ),
                        );
                      } else if (index == 4) {
                        return Container(
                          width: (375.w - 30.w),
                          height: (375.w - 45.w) * 0.5,
                          child: GestureDetector(
                            child: CommemorateItemWidget(
                              style: 4,
                              bgImgPath:
                                  'assets/images/commemorate_style_bg_5.png',
                              titleStr: '纪念日',
                              startRichStr: '还有',
                              centerRichStr: '12',
                              endRichStr: '天',
                              timeStr: '每年1.1',
                            ),
                            onTap: () => _itemGesClick(index),
                          ),
                        );
                      } else if (index == 5) {
                        return Container(
                          width: (375.w - 30.w),
                          height: (375.w - 45.w) * 0.5,
                          child: GestureDetector(
                            child: CommemorateItemWidget(
                              style: 5,
                              bgImgPath:
                                  'assets/images/commemorate_style_bg_6.png',
                              titleStr: '纪念日',
                              startRichStr: '还有',
                              centerRichStr: '12',
                              endRichStr: '天',
                              timeStr: '每年1.1',
                            ),
                            onTap: () => _itemGesClick(index),
                          ),
                        );
                      } else {
                        return Container(
                          height: 40.h,
                        );
                      }
                    },
                  ),
                ),
              ),
            ),
            MyAppBar(
              context,
              false,
              title: '选择卡片',
              rightType: 2,
              paddingTop: MediaQuery.of(context).padding.top,
            ),
          ],
        ),
      ),
    );
  }

  //点击的动作
  void _itemGesClick(int index) {
    var model = CommemorateItemsData(
        id: null,
        name: '',
        date: '',
        style: index,
        is_repeat: true,
        type: 0,
        allNumCount: state.numberCommemorate);

    Get.offNamed(Routes.commemorateAddEditPage,
        parameters: {'model': jsonEncode(model)});
  }
}
