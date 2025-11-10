import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';

import '../../../main.dart';
import '../widget/puy_instructions_widget.dart';
import 'onePeoplePage/one_people_page_view.dart';
import 'twoPeoplePage/two_people_page_view.dart';
import 'vip_page_logic.dart';
import 'vip_page_state.dart';

class VipPagePage extends StatelessWidget {
  VipPagePage({Key? key}) : super(key: key);

  final VipPageLogic logic = Get.put(VipPageLogic());
  final VipPageState state = Get.find<VipPageLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          child: Column(
            children: [
              _buildTopImage(),
              SizedBox(height: 12.w,),
              SizedBox(
                height: MediaQuery.of(context).size.height * 1.2,
                child: PageView.builder(
                  controller: state.onPageController,
                  itemCount: 2,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    return index == 0
                        ? TwoPeoplePagePage()
                        : OnePeoplePagePage();
                  },
                ),
              ),
              PuyInstructionsWidget(text: globalStoreData.globalConfig.value?.vipPagePuyInstructions ?? ''),
              SizedBox(height: 70.w,)
            ],
          ),
        ),
        _buildBottomCheck()
      ],
    );
  }

  /// 顶部图片
  _buildTopImage() {
    return Image.asset(
      'assets/images/vip_top_img.webp',
      width: 327.w,
      height: 65.w,
      fit: BoxFit.fill,
    );
  }

  /// 底部切换
  _buildBottomCheck() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        height: 80.w,
        margin: EdgeInsets.only(top: 20.w),
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30)), // 设置圆角
        ),
        child: Stack(
          children: [
            Container(
              alignment: Alignment.center,
              width: double.infinity,
              height: 60.w,
              margin: EdgeInsets.only(top: 20.w),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30)), // 设置圆角
              ),
            ),
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(left: 80.w, right: 80.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    child: Column(
                      children: [
                        Obx(() => Image.asset(
                          state.currentIndex.value == 0
                              ? 'assets/images/vip_page_btm_y.webp'
                              : 'assets/images/vip_page_btm_n.webp',
                          width: 46.w,
                          height: 46.w,
                          fit: BoxFit.fill,
                        )),
                        Text(
                          '双人',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: ColorUtil.color_7C565B,
                            fontWeight: FontWeight.w700,
                          ),
                        )
                      ],
                    ),
                    onTap: () {
                      logic.checkPage(0);
                    },
                  ),
                  GestureDetector(
                    child: Column(
                      children: [
                        Obx(() => Image.asset(
                          state.currentIndex.value == 1
                              ? 'assets/images/vip_page_btm_dr_y.webp'
                              : 'assets/images/vip_page_btm_dr_n.webp',
                          width: 46.w,
                          height: 46.w,
                          fit: BoxFit.fill,
                        )),
                        Text(
                          '单人',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: ColorUtil.color_7C565B,
                            fontWeight: FontWeight.w700,
                          ),
                        )
                      ],
                    ),
                    onTap: () {
                      logic.checkPage(1);
                    },
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}