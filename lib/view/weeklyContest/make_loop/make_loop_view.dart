import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/core/utils/debouncer_extension.dart';

import '../../../constant/ColorUtil.dart';
import '../../../core/utils/my_sp_util.dart';
import '../../../core/widget/datetime_picker/date_format.dart';
import 'make_loop_logic.dart';
import 'make_loop_state.dart';

class MakeLoopPage extends StatelessWidget {
  MakeLoopPage({Key? key}) : super(key: key);

  final MakeLoopLogic logic = Get.put(MakeLoopLogic());
  final MakeLoopState state = Get.find<MakeLoopLogic>().state;

  @override
  Widget build(BuildContext context) {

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
              child: AnimatedOpacity(
                opacity: 1.0,
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                child:Obx(() => LottieBuilder.asset(
                  state.twoLottieUrl.value,
                  repeat: true,
                  fit: BoxFit.cover,
                  controller: state.twoAnimationController,
                )),
              ),
            ),
            Obx(() => AnimatedOpacity(
              opacity: state.isShowFurnitureInfo.value ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              child: AnimatedBuilder(
                animation: state.furnitureScaleController, // 使用缩放控制器统一控制出现动画
                builder: (context, child) {
                  return Transform.scale(
                    scale: state.furnitureScaleAnimation?.value ?? 0.0,
                    child: SizedBox(
                      height: 400.w,
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: 30.w,),
                              Image.network(
                                '${state.designMakeBeanList[state.loopIndex.value].popImg}',
                                width: 220.w,
                                height: 220.w,
                                fit: BoxFit.fill,
                              ),
                            ],
                          ),
                          Container(
                            width: 167.w,
                            height: 47.w,
                            margin: EdgeInsets.only(bottom: 40.w), // 调整间距
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/images/vcm_make_name_bg1.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${state.designMakeBeanList[state.loopIndex.value].name}',
                              style: TextStyle(
                                fontSize: 20.sp,
                                color: ColorUtil.color_A06500,
                                fontWeight: FontWeight.w700,
                                fontFamily: "jnbbhFont",
                              ),
                            ),
                          ),
                          Container(
                            width: 154.w,
                            height: 28.w,
                            margin: EdgeInsets.only(top: 10.w), // 调整间距
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/images/vcm_make_name_bg2.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${state.designMakeBeanList[state.loopIndex.value].cate?.parentCateName}-${state.designMakeBeanList[state.loopIndex.value].cate?.name}',
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: ColorUtil.color_6F5426,
                                fontWeight: FontWeight.w700,
                                fontFamily: "jnbbhFont",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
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
