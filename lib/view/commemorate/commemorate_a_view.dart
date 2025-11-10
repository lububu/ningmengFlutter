import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';
import 'package:mika/view/commemorate/commemorate_widget/CommemorateDialogSelect.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/view/commemorate/commemorate_widget/CommemorateItemWidget.dart';
import 'package:mika/view/commemorate/data/commemorate_data.dart';

import 'commemorate_a_logic.dart';
import 'commemorate_a_state.dart';

///纪念日首页
class CommemoratePage extends StatelessWidget {
  CommemoratePage({Key? key}) : super(key: key);

  final CommemorateLogic logic = Get.put(CommemorateLogic());
  final CommemorateState state = Get.find<CommemorateLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
            //定义一个这个，把父的大小撑开
            Positioned(
              child: SizedBox(
                width: 375.w,
                height: 812.h,
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: state.statusBarHeight.value + 44.h),
              child: Obx(
                () => SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(15, 0, 0, 0),
                  child: Wrap(
                    spacing: 15.w,
                    runSpacing: 15,
                    children: List.generate(
                      state.commemorateList.value.length + 1,
                      (index) {
                        if (index == state.commemorateList.value.length) {
                          return Container(
                            height: 100.h,
                          );
                        }
                        final itemData = state.commemorateList.value[index];
                        final dateModel = itemData.getModelDate();
                        return Container(
                          width: itemData.isWide ? 345.w : (375.w - 45.w) * 0.5,
                          height: (375.w - 45.w) * 0.5,
                          alignment: Alignment.center,
                          child: GestureDetector(
                            child: CommemorateItemWidget(
                              style:
                                  itemData.type == 1 ? 0 : itemData.style ?? 0,
                              bgImgPath: itemData.imgPathStr,
                              titleStr: itemData.name ?? '',
                              startRichStr: dateModel.startStr,
                              centerRichStr: dateModel.centerStr,
                              endRichStr: dateModel.endStr,
                              timeStr: itemData.getDateStr(),
                            ),
                            onTap: () {
                              if (itemData.type == 1) {
                                Get.toNamed(Routes.commemorateAddEditPage,
                                    parameters: {
                                      'model': jsonEncode(itemData)
                                    });
                                return;
                              }
                              _showSelectDialog(itemData, context);
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 37.w,
              bottom: 30.h,
              child: GestureDetector(
                child: Container(
                  width: 300.w,
                  height: 56.h,
                  margin: const EdgeInsets.only(top: 60, bottom: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28.h),
                    image: const DecorationImage(
                        image:
                            AssetImage('assets/images/commemorate_btn_y.png'),
                        fit: BoxFit.fill),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '添加纪念日',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_7C565B,
                    ),
                  ),
                ),
                onTap: () {
                  //传个值
                  Get.toNamed(Routes.commemorateSelectModelPage,
                      arguments: state.commemorateList.value.length);
                },
              ),
            ),
            // ),
            MyAppBar(
              context,
              false,
              title: '纪念日',
              rightType: 2,
              paddingTop: MediaQuery.of(context).padding.top,
            ),
          ],
        ),
      ),
    );
  }

  _showSelectDialog(CommemorateItemsData data, BuildContext context) {
    Get.bottomSheet(
      enableDrag: false,
      PopScope(
        canPop: true,
        child: CommemorateDialogSelect(
          isCertificate: data.type == 1,
          editFun: () {
            Get.toNamed(Routes.commemorateAddEditPage,
                parameters: {'model': jsonEncode(data)});
          },
          deleteFun: () {
            //再弹个确认弹窗
            showPublicDizzyDialog(context, '确认删除纪念日吗？', '确认删除', '取消', () {
              logic.deleteCommemorate(data.id ?? 0);
            }, () {});
          },
        ),
      ),
    );
  }
}
