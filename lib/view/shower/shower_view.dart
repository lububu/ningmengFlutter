import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/constant/ColorUtil.dart';

import '../../core/widget/appbar/my_appbar.dart';
import 'shower_logic.dart';
import 'shower_state.dart';

/// 洗澡（清洁）
class ShowerPage extends StatelessWidget {
  ShowerPage({Key? key}) : super(key: key);

  final ShowerLogic logic = Get.put(ShowerLogic());
  final ShowerState state = Get.find<ShowerLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/shower_bg.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 136.h + MediaQuery.of(context).padding.top.h,
                ),
                Text(
                  'Mika脏脏的，帮Ta洗澡吧！',
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_845D5B),
                ),
                SizedBox(
                  height: 16.h,
                ),
                _buildShowerProgress(),
                _buildMika(),
              ],
            ),
          ),
          // 全屏遮罩层
          Obx(() => Visibility(
            visible: state.isFirstTime.value,
            child: Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.5),
              ),
            ),
          )),
          // 透明区域（与 shower_sz 图片位置对齐）
          Obx(() => Visibility(
            visible: state.isFirstTime.value,
            child: Positioned(
              top: 358,
              right: 57,
              child: Container(
                width: 100, // 替换为实际宽度
                height: 100, // 替换为实际高度
                color: Colors.transparent,
              ),
            ),
          )),
          // 刷子组件，位置固定，通过偏移量调整
          Positioned(
            top: 458,
            right: 85,
            child: Obx(
                  () => Stack(
                children: [
                  Visibility(
                    visible: state.isClean.value,
                    child: Transform.translate(
                      offset: state.dragOffset.value,
                      child: Image.asset(
                        'assets/images/shower_sz.png',
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  Visibility(
                    visible: !state.isClean.value,
                    child: AnimatedBuilder(
                      animation: logic.autoSlideAnimation!,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: logic.autoSlideAnimation!.value,
                          child: child,
                        );
                      },
                      child: Image.asset(
                        'assets/images/shower_sz.png',
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // 全屏手势检测，捕获拖动事件
          GestureDetector(
            onPanStart: logic.handlePanStart,
            onPanUpdate: logic.handlePanUpdate,
            onPanEnd: logic.handlePanEnd,
            behavior: HitTestBehavior.opaque,
            child: Container(
              color: Colors.transparent,
            ),
          ),
          MyAppBar(
            context,
            false,
            paddingTop: MediaQuery.of(context).padding.top,
            bgColor: Colors.transparent,
            title: '',
          ),
        ],
      ),
    );
  }

  String getMikaLottie() {
    var mikaLottie = '';
    switch(state.mikaStatus.value){
      case 0:
        switch(logic.userCenter.user?.mika?.level){
          case 1:
            mikaLottie = 'assets/lottie/shower/dirty/data.json';
            break;
          case 2:
            mikaLottie = 'assets/lottie/shower/dirtyShaonian/data.json';
            break;
        }
        break;
      case 1:
        switch(logic.userCenter.user?.mika?.level){
          case 1:
            mikaLottie = 'assets/lottie/shower/clean/data.json';
            break;
          case 2:
            mikaLottie = 'assets/lottie/shower/cleanShaonian/data.json';
            break;
        }
        break;
    }
    return mikaLottie;
  }

  /// 洗澡进度条
  Widget _buildShowerProgress() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          children: [
            Container(
              width: 217.w,
              height: 44.h,
              alignment: Alignment.centerLeft,
              margin: const EdgeInsets.only(left: 8, right: 8, top: 8),
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
            ),
            Obx(() => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              width: 217.w * state.progress.value.clamp(0.0, 1.0),
              height: 44.h,
              margin: const EdgeInsets.only(left: 8, right: 8, top: 8),
              decoration: const BoxDecoration(
                color: ColorUtil.color_FFC6BE,
                borderRadius: BorderRadius.all(Radius.circular(22)),
              ),
            )),
            Container(
              width: 217.w,
              height: 44.h,
              alignment: Alignment.centerLeft,
              margin: const EdgeInsets.only(left: 8, right: 8, top: 8),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/xz_bg.png'),
                  fit: BoxFit.fill,
                ),
              ),
            )
          ],
        )
      ],
    );
  }

  /// Mika
  Widget _buildMika() {
    return Container(
      width: 307.w,
      height: 264.h,
      margin: const EdgeInsets.only(top: 144),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/shower_pen.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                child: Obx(() => Lottie.asset(
                  getMikaLottie(),
                  width: 190.w,
                  height: 190.h,
                  fit: BoxFit.contain,
                  repeat: true,
                  reverse: true,
                  onLoaded: (value) {},
                  onWarning: (w) {},
                )),
              ),
              Obx(() => Visibility(
                visible: state.isClean.value,
                child: Container(
                  child: Lottie.asset(
                    'assets/lottie/shower/bubbles/data.json',
                    width: 170.w,
                    height: 170.h,
                    fit: BoxFit.contain,
                    repeat: true,
                    reverse: true,
                    onLoaded: (value) {},
                    onWarning: (w) {},
                  ),
                ),
              ))
            ],
          )
        ],
      ),
    );
  }
}
