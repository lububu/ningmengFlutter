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

Future showNetworkImagesChallengeWatchDialog(String videoUrl) {
 return  showDialog(
      context: Get.context!,
      barrierDismissible: false,
      useSafeArea: false,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: Center(
            child: PopScope(
                canPop: false,
                child: NetworkImagesChallengeWatchDialog(
                  videoUrl: videoUrl,
                )),
          ),
        );
      });
}

/// 互动游戏视频播放弹窗（梗图挑战）
class NetworkImagesChallengeWatchDialog extends StatefulWidget {
  String videoUrl;

  NetworkImagesChallengeWatchDialog({
    Key? key,
    required this.videoUrl,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _NetworkImagesChallengeWatchDialogState();
  }
}

class _NetworkImagesChallengeWatchDialogState
    extends State<NetworkImagesChallengeWatchDialog> {

  late VlcPlayerController _videoPlayerController;

  _NetworkImagesChallengeWatchDialogState();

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
          children: [
            _buildAppBar(),
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 11, bottom: 26),
                  child: Column(
                    children: [
                      Container(
                        width: 375.w,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image:
                            AssetImage('assets/images/game_img1_dialog.png'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        padding: EdgeInsets.only(left: 33.w, right: 33.w, top: 36.h, bottom: 20.h),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: VlcPlayer(
                            controller: _videoPlayerController,
                            aspectRatio: 16 / 9,
                            placeholder: const Center(child: CircularProgressIndicator()),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 120.h,
                      ),
                      SizedBox(
                        height: 106.h,
                      ),
                    ],
                  ),
                ),
              ],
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
