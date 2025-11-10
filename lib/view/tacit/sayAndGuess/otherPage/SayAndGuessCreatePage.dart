import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:get/get.dart';
import 'package:mika/bean/act_word_list_data.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/permission/permission_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/net/api.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/tacit/sayAndGuess/otherPage/audio_record.dart';
import 'package:mika/view/utils/global_utils.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vibration/vibration.dart';

import '../../../../app.dart';
import '../../../../bean/say_and_guess_result.dart';
import '../../../../dialog/public_dialog.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../message/message_manager.dart';
import '../../../../utils/Analytics.dart';
import '../../../../utils/text_input_limit.dart';

///你演我猜选择题目界面
class SayAndGuessCreatePage extends StatefulWidget {
  @override
  _SayAndGuessCreatePageState createState() => _SayAndGuessCreatePageState();
}

class _SayAndGuessCreatePageState extends State<SayAndGuessCreatePage>
    with WidgetsBindingObserver {
  late var statusBarHeight = 0.0;
  var selectIndex = -1;
  var words = <ActWordItems>[];
  var changeButtonBgWhite = false;
  var showAudioRecord = false;
  VlcPlayerController? controller;
  AudioRecordLogic audioRecordLogic = AudioRecordLogic();
  late FlutterSoundRecorder _audioRecorder;

  var canShowPlay = true;
  String placeImg = "";
  SayAndGuessResult? result;

  StreamSubscription<RecordingDisposition>? _recordingSubscription;

  @override
  void initState() {
    super.initState();
    ssReportSSEEvent("tacit_speak_im", parameters: {"page_name": "出题页"});
    WidgetsBinding.instance.addObserver(this);
    setState(() {
      statusBarHeight = MediaQuery.of(Get.context!).padding.top;
    });
    requestData();
    _initAudioRecorder();
  }

  @override
  void dispose() {
    _recordingSubscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      _reinitVideoPlayer();
    }
  }

  restart() async {
    if (controller?.value.isPlaying == true) {
      await controller?.seekTo(Duration.zero);
      await controller?.pause();
      controller?.removeListener(restart);
    }
  }

  void _reinitVideoPlayer() async {
    ///处理当播放状态是Ended的时候
    if (controller?.value.isEnded == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await controller?.stop();
        await controller?.play();
        controller?.addListener(restart);
      });
    }
  }

  final codec = Codec.aacADTS;

// 初始化录音器
  void _initAudioRecorder() async {
    _audioRecorder = FlutterSoundRecorder();
    await _audioRecorder.openRecorder();
    _recordingSubscription = _audioRecorder.onProgress?.listen((event) {
      ///录音时长最多1分钟
      if (event.duration.inMilliseconds > 20000) {
        print("onProgressEnd");
        stopAudioRecord();
      }
    });
    await _audioRecorder.setSubscriptionDuration(
      const Duration(milliseconds: 100), // 100 ms
    );
  }

  ///音频数据
  String? audioData;
  String _currentAudioPath = "";
  int startTime = 0;

  restartVideo() async {
    print("restartVideo:${controller?.value}");
    final playValue = controller?.value;
    if (playValue?.isPlaying == true && playValue?.isInitialized == true) {
      controller?.removeListener(restartVideo);
      await Future.delayed(const Duration(milliseconds: 100));
      await controller?.pause();
      await Future.delayed(const Duration(milliseconds: 100));
      await controller?.seekTo(Duration.zero);
    }
  }

  ///录音
  startAudioRecord() async {
    if (audioData?.isNotEmpty == true) {
      return;
    }
    final result = await PermissionUtil.hasPermission(Permission.microphone);
    if (!result) {
      _requestMicPermission();
      return;
    }
    audioRecordLogic.cancelAction.value = false;
    restartVideo();
    setState(() {
      showAudioRecord = true;
    });
    final tempDir = await getTemporaryDirectory();
    _currentAudioPath =
        '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.aac';
    try {
      startTime = DateTime.now().millisecondsSinceEpoch;
      await _audioRecorder.startRecorder(
        toFile: _currentAudioPath,
        codec: codec,
      );
    } catch (e) {
      //Codec not supported.
      print("录音启动失败:${e.toString()}");
      MyToastUtil.showFormalToast('录音启动失败 :  $e');
    }
  }

  stopAudioRecord() async {
    print("停止录音");
    if (!showAudioRecord) {
      return;
    }
    setState(() {
      showAudioRecord = false;
    });
    try {
      await _audioRecorder.stopRecorder();
      final duration = DateTime.now().millisecondsSinceEpoch - startTime;
      final file = File(_currentAudioPath);
      if (duration < 1000 || await file.length() == 0) {
        MyToastUtil.showFormalToast('录音时间太短');
        if (await file.exists()) {
          file.delete();
        }
        _currentAudioPath = "";
        return;
      }
      if (audioRecordLogic.cancelAction.value) {
        if (await file.exists()) {
          file.delete();
        }
        _currentAudioPath = "";
        return;
      }
      setState(() {
        audioData = _currentAudioPath;
      });
    } catch (e) {
      MyToastUtil.showFormalToast('录音保存失败');
    }
  }

  _requestMicPermission() async {
    Permission permission = Permission.microphone;

    showPublicPermissionDialog(
        Get.context!, '“Mika”获取你的麦克风权限以用于哔哔语音消息', '', '', false, () {}, () {});

    int startTime = DateTime.now().millisecondsSinceEpoch;
    final isGranted = await PermissionUtil.invokePermission(permission);
    if (isGranted) {
      closePublicPermissionDialog();
    } else {
      if ((DateTime.now().millisecondsSinceEpoch - startTime) < 500) {
        showPublicPermissionDialog(
            Get.context!, '“Mika”获取你的麦克风权限以用于哔哔语音消息', '不允许', '去设置', true, () {
          closePublicPermissionDialog();
        }, () {
          if (Platform.isIOS) {
            SettingManager.openAppSettings();
          } else if (Platform.isAndroid) {
            openAppSettings();
          }
          closePublicPermissionDialog();
        });
      } else {
        closePublicPermissionDialog();
        MyToastUtil.showFormalToast('获取权限失败辣~');
      }
    }
  }

  initPlayer() async {
    try {
      await controller?.stop();
      await controller?.dispose();
    } catch (e) {
      print(e);
    }
    final video = VlcPlayerController.network(result!.video,
        autoInitialize: true,
        hwAcc: HwAcc.full,
        autoPlay: true,
        options: VlcPlayerOptions());
    video!.addListener(() {
      if (video.value.isPlaying != true) {
        if (canShowPlay) {
          return;
        }
        setState(() {
          canShowPlay = true;
        });
      } else if (video.value.isPlaying) {
        if (!canShowPlay) {
          return;
        }
        setState(() {
          canShowPlay = false;
        });
      }
    });

    setState(() {
      controller = video;
    });
  }

  playVideo() async {
    if (controller?.value?.isEnded == true) {
      await controller?.stop();
    }
    controller?.play();
  }

  requestData() async {
    try {
      var data = await Api.post((client) => client.randomTacitAudio(),
          isShowDialog: true);
      result = data;
      if (data?.video?.isNotEmpty == true) {
        await initPlayer();
      }
    } catch (e) {
      MyToastUtil.showFormalToast("请求数据失败");
      Get.back();
      return;
    }
  }

  confirm() async {
    if (fastClick()) {
      return;
    }
    if (audioData?.isNotEmpty != true) {
      MyToastUtil.showFormalToast("请先去录音哟");
      return;
    }
    Uint8List audioBytes = await File(_currentAudioPath).readAsBytes();
    // 转换为 Base64 字符串
    final data = base64Encode(audioBytes);
    try {
      var requestResult = await Api.post(
          (client) => client.confirmTacitAudio(result!.id, data),
          isShowDialog: true);
      if ((requestResult?.id ?? 0) > 0) {
        ssReportSSEEvent("tacit_speak_suc",
            parameters: {"name": "${requestResult?.id}"});
        MessageManager.syncStatusMessage(
            MessageManager.MESSAGE_SAY_AND_GUESS_SET);
        App.eventBus.fire(RefreshTacitEvent());
        App.eventBus.fire(SpeakPageRefreshEvent());
        Get.offNamed(Routes.sayAndGuessPage, arguments: requestResult?.id);
      } else {
        MyToastUtil.showFormalToast("出题失败啦");
      }
    } catch (e) {
      print(e);
      MyToastUtil.showFormalToast("出题失败啦");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.only(top: statusBarHeight),
            decoration: BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage(assetPath("act_page_bg.webp")))),
            child: Stack(
              children: [
                Positioned(
                    top: 14.w,
                    left: 0,
                    right: 0,
                    child: Align(
                      alignment: Alignment.center,
                      child: Image.asset(
                          width: 154.w,
                          height: 25.w,
                          fit: BoxFit.fill,
                          assetPath("say_and_guess_title_icon.webp")),
                    )),
                Positioned(
                    top: 4.w,
                    left: 12.w,
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        padding: EdgeInsets.all(5.w),
                        child: Image.asset(
                            fit: BoxFit.fill,
                            width: 26.w,
                            height: 26.w,
                            assetPath("back_img.webp")),
                      ),
                    )),
                Positioned(
                    left: 16.w,
                    right: 16.w,
                    top: 170.w,
                    child: Image.asset(
                        height: 397.w,
                        fit: BoxFit.fill,
                        assetPath("act_word_card_2_bg.webp"))),
                Center(
                  widthFactor: 1,
                  child: Container(
                    width: 375.w,
                    height: 517.w,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(
                                assetPath("say_and_guess_question_bg.webp")),
                            fit: BoxFit.fill)),
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Positioned(
                            left: 41.w,
                            right: 41.w,
                            top: 108.w,
                            child: AspectRatio(
                              aspectRatio: 16 / 9,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10.w),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    if (controller != null)
                                      VlcPlayer(
                                        key: ValueKey(controller),
                                        controller: controller!,
                                        aspectRatio: 16 / 9,
                                        placeholder: Container(
                                          color: Colors.grey,
                                        ),
                                      ),
                                    Container(
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10.w),
                                          border: Border.all(
                                              color: const Color(0xffFEDC9A),
                                              width: 2.w)),
                                    ),
                                    if (canShowPlay)
                                      GestureDetector(
                                        onTap: () async {
                                          Future.microtask(() {
                                            playVideo();
                                          });
                                        },
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(8.w),
                                                color: const Color(0x33000000),
                                              ),
                                              margin: EdgeInsets.all(2.w),
                                            ),
                                            Image.asset(
                                                width: 75.w,
                                                height: 75.w,
                                                assetPath(
                                                    "say_and_guess_play_icon.webp"))
                                          ],
                                        ),
                                      )
                                  ],
                                ),
                              ),
                            )),
                        Positioned(
                          bottom: 143.w,
                          child: GestureDetector(
                            onPanDown: (_) {
                              if (fastClick(duration: 400)) {
                                return;
                              }
                              startAudioRecord();
                            },
                            onPanUpdate: (detail) async {
                              final cancel = detail.localPosition.dy < -50;
                              if (cancel !=
                                  audioRecordLogic.cancelAction.value) {
                                audioRecordLogic.cancelAction.value = cancel;
                                if (await Vibration.hasVibrator() == true) {
                                  Vibration.vibrate(duration: 50);
                                }
                              }
                            },
                            onPanEnd: (_) {
                              stopAudioRecord();
                            },
                            onPanCancel: () {},
                            child: Image.asset(
                                width: 75.w,
                                height: 75.w,
                                fit: BoxFit.fill,
                                assetPath((audioData?.isNotEmpty == true)
                                    ? "say_and_guess_audio_recorded.webp"
                                    : "say_and_guess_start_record.webp")),
                          ),
                        ),
                        (audioData?.isNotEmpty == true)
                            ? Positioned(
                                bottom: 123.w,
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      audioData = null;
                                    });
                                  },
                                  child: Text(
                                    "重新录音",
                                    style: TextStyle(
                                        fontFamily: FontFamily.jcytFont,
                                        fontSize: 11.sp,
                                        decoration: TextDecoration.underline,
                                        decorationStyle:
                                            TextDecorationStyle.solid,
                                        decorationColor:
                                            const Color(0xffEAC47B),
                                        decorationThickness: 2,
                                        color: const Color(0xffEAC47B)),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              )
                            : Positioned(
                                bottom: 123.w,
                                child: Text(
                                  "请学习Ta的声音",
                                  style: TextStyle(
                                      fontFamily: FontFamily.jcytFont,
                                      fontSize: 11.sp,
                                      color: ColorUtil.color_7E585C),
                                  textAlign: TextAlign.center,
                                ),
                              )
                      ],
                    ),
                  ),
                ),
                Positioned(
                    right: 16.w,
                    left: 16.w,
                    bottom: 20.w,
                    child: buildSetButton()),
              ],
            ),
          ),
          if (showAudioRecord)
            AudioRecordWidget(
              logic: audioRecordLogic,
            )
        ],
      ),
    );
  }

  bool isDownFresh = false;

  /// 出题按钮
  Widget buildSetButton() {
    return Container(
      height: 54.w,
      child: Row(
        children: [
          // 刷新题
          GestureDetector(
            child: Transform.scale(
              alignment: Alignment.center,
              scale: isDownFresh ? 0.9 : 1.0,
              child: Container(
                width: 56.w,
                height: 56.h,
                margin: EdgeInsets.only(right: 6.w),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/qa_set_refresh.png'),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
            onPanDown: (_) {
              setState(() {
                isDownFresh = true;
              });
            },
            onPanCancel: () async {
              await Future.delayed(Duration(milliseconds: 100));
              setState(() {
                isDownFresh = false;
              });
            },
            onTap: () {
              controller?.pause();
              requestData();
            },
          ),
          SizedBox(
            width: 4.w,
          ),
          // 确认出题
          Expanded(
            child: GestureDetector(
              child: Container(
                width: double.infinity,
                height: 56.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage((audioData?.isNotEmpty == true)
                        ? 'assets/images/jc_yes.webp'
                        : "assets/images/jc_not.webp"),
                    fit: BoxFit.fill,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  '确认出题',
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_7C565B),
                ),
              ),
              onTap: () {
                confirm();
              },
            ),
          )
        ],
      ),
    );
  }
}
