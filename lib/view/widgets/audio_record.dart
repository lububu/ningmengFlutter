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
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            top: 0,
            child: Container(
              color: ColorUtil.color_dialog_bg,
            )),
        Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Obx(() => widget.logic.cancelAction.value
                ? Image.asset(
                    assetPath("audio_record_bottom_unrecording.png"),
                    fit: BoxFit.fill,
                  )
                : Image.asset(
                    assetPath("audio_record_bottom_recording.png"),
                    fit: BoxFit.fill,
                  ))),
        Positioned(
            bottom: 189.w,
            child: Obx(() => widget.logic.cancelAction.value
                ? Image.asset(assetPath("audio_record_cancel_active.png"))
                : Image.asset(assetPath("audio_record_cancel_enactive.png")))),
        Positioned(
            bottom: 320.w,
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
          bottom: 261.w,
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
        )
      ],
    );
  }
}

class AudioRecordLogic extends GetxController {
  var cancelAction = false.obs;
}
