import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/widget/datetime_picker/date_format.dart';

import '../../../constant/ColorUtil.dart';
import '../../../core/utils/my_sp_util.dart';
import '../../../core/widget/appbar/my_appbar.dart';
import 'make_logic.dart';
import 'make_state.dart';

class MakePage extends StatelessWidget {
  MakePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    final String uniqueTag = Get.arguments["uniqueTag"] ?? MySPUtil.get("makePageKey");
    final MakeLogic logic = Get.put(MakeLogic(), tag: uniqueTag);
    final MakeState state = logic.state;

    return Scaffold(
      body: WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/vcm_make_bg.webp'),
                    fit: BoxFit.fill,
                  ),
                )),
            Container(
              color: ColorUtil.color_70A0A0A0,
            ),
            SizedBox(
              width: double.infinity,
              child: LottieBuilder.asset(
                "assets/lottie/raffle/first/data.json",
                repeat: true,
                fit: BoxFit.cover,
                controller: state.firstAnimationController,
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: Obx(() => AnimatedOpacity(
                // 透明度从0（完全透明）到1（完全不透明）
                opacity: state.isShowTwoLottie.value ? 1.0 : 0.0,
                // 动画时长
                duration: const Duration(milliseconds: 600),
                // 动画曲线，使效果更自然
                curve: Curves.easeInOut,
                child: Transform.scale(
                  // 缩放比例从0（很小）到1（原始大小）
                  scale: state.isShowTwoLottie.value ? 1.0 : 0.5,
                  child: LottieBuilder.asset(
                    state.twoLottieUrl.value,
                    repeat: true,
                    fit: BoxFit.cover,
                    controller: state.twoAnimationController,
                  ),
                ),
              )),
            ),
            Obx(() => AnimatedOpacity(
              opacity: state.isShowFurnitureInfo.value ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              child: AnimatedBuilder(
                animation: state.furnitureScaleController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: state.furnitureScaleAnimation?.value ?? 0.0,
                    child: Image.network(
                      '${state.designMakeBean.value?.popImg}',
                      width: 220.w,
                      height: 220.w,
                      fit: BoxFit.fill,
                    ),
                  );
                },
              ),
            )),
            Obx(() => AnimatedOpacity(
              opacity: state.isShowFurnitureInfo.value ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              child: Transform.scale(
                scale: state.isShowFurnitureInfo.value ? 1.0 : 0.5,
                child: Container(
                  width: 167.w,
                  height: 47.w,
                  margin: EdgeInsets.only(top: 280.w),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/vcm_make_name_bg1.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '${state.designMakeBean.value?.name}',
                    style: TextStyle(
                      fontSize: 20.sp,
                      color: ColorUtil.color_A06500,
                      fontWeight: FontWeight.w700,
                      fontFamily: "jnbbhFont",
                    ),
                  ),
                ),
              ),
            )),
            Obx(() => AnimatedOpacity(
              opacity: state.isShowFurnitureInfo.value ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              child: Transform.scale(
                scale: state.isShowFurnitureInfo.value ? 1.0 : 0.5,
                child: Container(
                  width: 154.w,
                  height: 28.w,
                  margin: EdgeInsets.only(top: 375.w),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/vcm_make_name_bg2.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '${state.designMakeBean.value?.cate?.parentCateName}-${state.designMakeBean.value?.cate?.name}',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: ColorUtil.color_6F5426,
                      fontWeight: FontWeight.w700,
                      fontFamily: "jnbbhFont",
                    ),
                  ),
                ),
              ),
            )),
            Positioned(
              bottom: 70.w,
              child: GestureDetector(
                onTap: () {
                  Get.back(result: true);
                }.myThrottle(milliseconds: 3000),
                child: Container(
                  color: Colors.transparent,
                  padding: EdgeInsets.only(
                      left: 30.w, right: 30.w, top: 12.w, bottom: 12.w),
                  child: Image.asset(
                    'assets/images/vcm_make_bake.webp',
                    width: 84.w,
                    height: 18.w,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
