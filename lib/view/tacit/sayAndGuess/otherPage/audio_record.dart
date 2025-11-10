import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/utils/utils.dart';

class AudioRecordWidget extends StatefulWidget {
  AudioRecordLogic logic;

  AudioRecordWidget({Key? key, required this.logic}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _AudioRecordWidgetState();
  }
}

class _AudioRecordWidgetState extends State<AudioRecordWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(

      color: ColorUtil.color_dialog_bg,
      alignment: Alignment.center,
      padding: EdgeInsets.only(top: MediaQuery.of(Get.context!).padding.top),
      child: Container(
        width: 375.w,
        height: 517.w,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [

            Positioned(
                bottom: 258.w,
                child: Obx(() => widget.logic.cancelAction.value
                    ? Image.asset(assetPath("audio_record_cancel_active.png"))
                    : Image.asset(
                        assetPath("audio_record_cancel_enactive.png")))),
            Positioned(
                bottom: 389.w,
                child: Obx(() => Container(
                      width: 165.w,
                      height: 87.w,
                      padding: EdgeInsets.only(
                          bottom: 27.w, top: 20.w, left: 47.w, right: 47.w),
                      decoration: BoxDecoration(
                          image: DecorationImage(
                        image: AssetImage(widget.logic.cancelAction.value
                            ? (assetPath("audio_record_red_bg.png"))
                            : (assetPath("audio_record_green_bg.png"))),
                        fit: BoxFit.fill,
                      )),
                      child: LottieBuilder.asset(
                        fit: BoxFit.fill,
                        "assets/lottie/recording/data.json",
                        repeat: true,
                      ),
                    ))),
            Positioned(
              bottom: 330.w,
              child: Obx(() => widget.logic.cancelAction.value
                  ? Text(
                      "取消",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontFamily: FontFamily.jcytFont,
                          fontWeight: FontWeight.w700),
                    )
                  : Text(
                      "松开 发送",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontFamily: FontFamily.jcytFont,
                          fontWeight: FontWeight.w700),
                    )),
            ),
            Positioned(
              bottom: 143.w,
              child: Image.asset(
                  width: 75.w,
                  height: 75.w,
                  fit: BoxFit.fill,
                  assetPath("say_and_guess_start_record.webp")),
            ),

          ],
        ),
      ),
    );
  }
}

class AudioRecordLogic extends GetxController {
  var cancelAction = false.obs;
}
