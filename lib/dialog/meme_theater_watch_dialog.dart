import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:screenshot/screenshot.dart';
import 'package:video_player/video_player.dart';

import '../constant/ColorUtil.dart';
import '../core/utils/my_toast_util.dart';
import '../user/user_center.dart';

Future showMemeTheaterWatchDialog(String videoUrl) {
  return showDialog(
      context: Get.context!,
      barrierDismissible: false,
      useSafeArea: false,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: Center(
            child: PopScope(
                canPop: false,
                child: MemeTheaterWatchDialog(
                  videoUrl: videoUrl,
                )),
          ),
        );
      });
}

/// 互动游戏视频播放弹窗（猫meme小剧场）
class MemeTheaterWatchDialog extends StatefulWidget {

  String videoUrl;

  MemeTheaterWatchDialog(
      {Key? key,
        required this.videoUrl,})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _MemeTheaterWatchDialogState();
  }
}

class _MemeTheaterWatchDialogState extends State<MemeTheaterWatchDialog> {

  late VlcPlayerController _videoPlayerController;

  _MemeTheaterWatchDialogState();

  var statusBarHeight = 0.0;

  @override
  void initState() {
    super.initState();
    statusBarHeight = MediaQuery.of(Get.context!).padding.top;
    _videoPlayerController = VlcPlayerController.network(
      widget.videoUrl,
      autoPlay: true,
      hwAcc: HwAcc.full,
      options: VlcPlayerOptions(),
    );
    _videoPlayerController.addListener(onEnd);
  }

  onEnd(){
    if(_videoPlayerController.value.isEnded){
      _videoPlayerController.removeListener(onEnd);
      Get.back();
    }
  }

  @override
  Future<void> dispose() async {
    super.dispose();
    await _videoPlayerController.stopRendererScanning();
    await _videoPlayerController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildAppBar(),
            Column(
              children: [
                SizedBox(
                  height: 96.h,
                ),
                Container(
                  width: 375.w,
                  height: 192.h,
                  padding: EdgeInsets.only(left: 10.w, right: 10.w, top: 12.h, bottom: 12.h),
                  margin: EdgeInsets.only(left: 30.w, right: 30.w),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/meme_bg2_dialog.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  /*child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: VlcPlayer(
                      controller: _videoPlayerController,
                      aspectRatio: 16 / 9,
                      placeholder: const Center(child: CircularProgressIndicator()),
                    ),
                  ),*/
                  child: Center(
                    child: SizedBox.expand(
                      child: FittedBox(
                        fit: BoxFit.cover,
                        child: SizedBox(
                          width: 335.w,
                          height: 192.h,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: VlcPlayer(
                              controller: _videoPlayerController,
                              aspectRatio: 335.h / 192.w,
                              placeholder: const Center(child: CircularProgressIndicator()),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  height: 229.h,
                  padding: EdgeInsets.only(top: 2.h),
                )
              ],
            ),
            Container(
              height: 54.h,
              margin: EdgeInsets.only(bottom: 50.h),
            ),
          ],
        ),
      ],
    );
  }

  /// AppBar
  Widget _buildAppBar() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: statusBarHeight),
      child: SizedBox(
        height: 67.h,
      ),
    );
  }
}
