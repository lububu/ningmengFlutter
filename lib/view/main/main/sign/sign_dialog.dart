import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';
import 'package:vibration/vibration.dart';

import '../../../../core/utils/my_toast_util.dart';
import '../../../../message/message_manager.dart';
import '../../../../net/api.dart';
import '../../../../utils/utils.dart';
import '../logic.dart';
import '../state.dart';

///签约
class SignPage extends StatelessWidget {
  SignPage({Key? key}) : super(key: key);

  final MainPageLogic logic = Get.find<MainPageLogic>();
  final MainPageState state = Get.find<MainPageLogic>().state;
  final UserManager userManager = Get.find<UserManager>();
  ShakeAnimationController controller = ShakeAnimationController();

  _shake() async {
    controller.start(shakeCount: 1);
    if (await Vibration.hasVibrator() == true) {
      if (await Vibration.hasAmplitudeControl() == true) {
        Vibration.vibrate(duration: 500, amplitude: 255);
      } else {
        Vibration.vibrate(duration: 500); // 振动500毫秒
      }
    }
  }

  _startSign() async {
    if (state.meIsSign.value) {
      return;
    }
    state.meIsSign.value = true;
    _shake();
    Api.post((client) => client.signContract()).then((v) {
      if (v == null) {
        return;
      }

      userManager.user?.hatch?.start_sign_timestamp =
          v?.start_sign_timestamp ?? 0;
      userManager.user?.hatch?.has_signed = v?.has_signed;
      userManager.user?.hatch?.sign_codes = v?.sign_codes;
      userManager.setUser(userManager.user);
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_SIGN_CHANGE);
      if (v.has_signed == true) {
        ssReportSSEEvent("cont_over", parameters: {"over": true});
        MyToastUtil.showFormalToast("签约成功");
      }
    });

    if (await Vibration.hasVibrator() == true) {
      Vibration.vibrate(duration: 500); // 振动500毫秒
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: 40,
              ),
              Obx(() => Text(
                    textAlign: TextAlign.center,
                    "${state.surplusTime.value}",
                    style: const TextStyle(
                        fontSize: 30,
                        color: Colors.white,
                        fontWeight: FontWeight.w700),
                  )),
              const SizedBox(
                height: 7,
              ),
              GestureDetector(
                onTap: () {
                  // _shake();
                },
                child: const Text(
                  textAlign: TextAlign.center,
                  "请在倒计时内共同签订契约",
                  style: TextStyle(
                      fontSize: 11,
                      color: Colors.white,
                      fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              Container(alignment: Alignment.center, child: _buildQiYue()),
              const SizedBox(
                height: 43,
              ),
            ],
          ),
          Obx(() {
            print("签约1：${state.meIsSign}");
            return !state.meIsSign.value
                ? Positioned(
                    bottom: 50,
                    right: 37,
                    child: GestureDetector(
                      onLongPress: () {
                        _startSign();
                      },
                      child: Column(
                        spacing: 10,
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(assetPath("sign_guide_icon.png")),
                          const Text(
                            textAlign: TextAlign.center,
                            "长按盖章",
                            style: TextStyle(
                                fontSize: 15,
                                color: Colors.white,
                                fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  )
                : const SizedBox();
          })
        ],
      ),
    );
  }

  _buildQiYue() {
    return Stack(
      children: [
        Image.asset(
          width: 375.w,
          height: 589.w,
          assetPath("sign_dialog_bg.webp"),
          fit: BoxFit.fill,
        ),
        Positioned(
            top: 203.w,
            left: 82.w,
            child: Container(
              width: 95.w,
              alignment: Alignment.center,
              child: Obx(() => Text(
                    maxLines: 1,
                    textAlign: TextAlign.center,
                    "${userManager.user?.name ?? ""}",
                    style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF7D565B),
                        fontWeight: FontWeight.w700),
                  )),
            )),
        Positioned(
            top: 203.w,
            right: 68.w,
            child: Container(
              width: 95.w,
              alignment: Alignment.center,
              child: Obx(() => Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    "${userManager.user?.other_user?.name ?? "--"}",
                    style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF7D565B),
                        fontWeight: FontWeight.w700),
                  )),
            )),
        Obx(
          () => (state.meIsSign.value)
              ? Positioned(
                  left: 137.w,
                  top: 204.w,
                  child: Image.asset(
                    assetPath("sign_tick_icon.png"),
                    fit: BoxFit.fitWidth,
                  ))
              : const SizedBox(),
        ),
        Obx(() => (state.otherIsSign.value)
            ? Positioned(
                left: 290.w,
                top: 204.w,
                child: Image.asset(
                  assetPath("sign_tick_icon.png"),
                  fit: BoxFit.fitWidth,
                ))
            : const SizedBox()),
        Positioned(
            top: 480.w,
            right: 80.w,
            child: ShakeAnimationWidget(
                isForward: false,
                shakeRange: 0.15,
                // shakeAnimationType: ShakeAnimationType.LeftRightShake,
                shakeAnimationController: controller,
                child: Obx(() => SizedBox(
                      width: 56.w,
                      height: 46.w,
                      child: Stack(
                        children: [
                          if (!state.hasSigned.value &&
                              !state.meIsSign.value &&
                              !state.otherIsSign.value)
                            Image.asset(
                              width: 56.w,
                              height: 46.w,
                              assetPath("sign_gray_hart.png"),
                              fit: BoxFit.fitWidth,
                            ),
                          AnimatedOpacity(
                            opacity:
                                (state.hasSigned.value || state.meIsSign.value)
                                    ? 1
                                    : 0,
                            duration: const Duration(milliseconds: 500),
                            child: Image.asset(
                              width: 28.w,
                              height: 46.w,
                              assetPath("sign_left.png"),
                              fit: BoxFit.fitWidth,
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: AnimatedOpacity(
                              opacity: (state.hasSigned.value ||
                                      state.otherIsSign.value)
                                  ? 1
                                  : 0,
                              duration: const Duration(milliseconds: 500),
                              child: Image.asset(
                                width: 28.w,
                                height: 46.w,
                                assetPath("sign_right.png"),
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onLongPress: () {
                              _startSign();
                            },
                            child: SizedBox(
                              width: 56.w,
                              height: 46.w,
                              child: Container(
                                color: Colors.transparent,
                              ),
                            ),
                          )
                        ],
                      ),
                    ))))
      ],
    );
  }
}
