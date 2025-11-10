import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../app.dart';
import '../../../../bean/mika_festivals_bean.dart';
import '../../../../bean/sign_contract_result.dart';
import '../../../../core/audio/audio_player_util.dart';
import '../../../../core/audio/bg_audio_player_util.dart';
import '../../../../core/permission/permission_util.dart';
import '../../../../core/utils/my_sp_util.dart';
import '../../../../core/utils/my_toast_util.dart';
import '../../../../dialog/public_dialog.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../main.dart';
import '../../../../net/api.dart';
import '../../../../route/Routes.dart';
import '../../../../user/user_center.dart';
import '../../../../utils/report_utils.dart';
import '../../../../utils/text_input_limit.dart';
import '../../../main/main/logic.dart';
import 'already_week_wish_state.dart';

class AlreadyWeekWishLogic extends GetxController with SingleGetTickerProviderMixin{
  final AlreadyWeekWishState state = AlreadyWeekWishState();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    state.mikaFestivalItem.value = Get.arguments['mikaFestivalItem'];

    initSkipAnimation();
    initFourthPageAnimation();
    initAudioRecorder();
    initExtinguishAnimation();
    initBlowAnimation();
    initSprinkleFlowersAnimation();
  }

  @override
  void onClose() {
    print('满周关闭页面---蛋糕');
    state.skipAnimationController.dispose();
    state.pageAnimationController.dispose();
    state.audioRecorder.closeRecorder();
    state.recordingSubscription?.cancel();
    state.extinguishAnimationController.dispose();
    state.blowAnimationController.dispose();
    state.sprinkleFlowersAnimationController.dispose();
    super.onClose();
  }

  /// --------------------------------------------------跳过动画相关
  /// 初始化和显示跳过动画
  void initSkipAnimation() {
    state.skipAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    state.skipAnimation = Tween<double>(begin: 0, end: 1)
        .animate(state.skipAnimationController)
      ..addListener(() {
        state.skipOpacity.value = state.skipAnimation.value;
      });
  }

  /// 启动跳过动画
  void showSkipAnimation() {
    state.skipAnimationController.forward();
  }

  /// --------------------------------------------------内容渐显动画相关
  /// 初始化内容显示动画
  void initFourthPageAnimation() {
    Future.delayed(const Duration(milliseconds: 500), () {
      state.pageAnimationController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1000),
      );

      state.pageAnimation = Tween<double>(begin: 0, end: 1)
          .animate(state.pageAnimationController)
        ..addListener(() {
          state.pageOpacity.value = state.pageAnimation.value;
        });

      state.pageAnimationController.forward();

      state.pageAnimation.addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          Future.delayed(const Duration(milliseconds: 5000), () {
            if(!state.isSkip.value){
              showSkipAnimation();
            }
          });
        }
      });
    });
  }

  /// --------------------------------------------------录音器相关
  /// 初始化录音器
  void initAudioRecorder() async {
    state.audioRecorder = FlutterSoundRecorder();
    await state.audioRecorder.openRecorder();
    state.recordingSubscription = state.audioRecorder.onProgress?.listen((event) {
      // 录音时长最多1分钟
      if (event.duration.inMilliseconds > 60000) {
        stopAudioRecord();
      }
    });
    await state.audioRecorder.setSubscriptionDuration(
      const Duration(milliseconds: 100),
    );
  }

  ///录音
  startAudioRecord() async {
    final result = await PermissionUtil.hasPermission(Permission.microphone);
    if (!result) {
      _requestMicPermission();
      return;
    }
    state.showAudioRecord.value = true;
    const codec = Codec.aacADTS;
    try {
      final tempDir = await getTemporaryDirectory();
      state.currentAudioPath.value = '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.aac';
      print("路径:${state.currentAudioPath.value}");
      await state.audioRecorder.startRecorder(
        toFile: state.currentAudioPath.value,
        codec: codec,
      );
    } catch (e) {
      print("录音失败：${e}");
      MyToastUtil.showFormalToast('录音启动失败 :  $e');
    }
  }

  /// 停止录音
  stopAudioRecord() async {
    if (!state.showAudioRecord.value) {
      return;
    }
    state.showAudioRecord.value = false;
    final cancel = state.audioRecordLogic.cancelAction.value;
    state.audioRecordLogic.cancelAction.value = false;
    try {
      await state.audioRecorder.stopRecorder();
      if (cancel) {
        return;
      }
      // 检查有效时长（示例：至少1秒）
      final file = File(state.currentAudioPath.value);
      if (await file.length() == 0) {
        MyToastUtil.showFormalToast('录音时间太短');
        return;
      }
      _sendAudioRecord();
    } catch (e) {
      MyToastUtil.showFormalToast('录音保存失败');
    }
  }

  /// 发送录音
  void _sendAudioRecord() async {
    AudioPlayerUtil.play('audio/already_week_send_success/already_week_send_success.mp3');
    state.isWishComplete.value = true;
    state.isSkip.value = true;
    state.isBlowComplete.value = true;
    startBlowAnimation();
    Future.delayed(const Duration(milliseconds: 500), () {
      startExtinguishAnimation();
    });
  }

  /// 获取麦克风权限
  _requestMicPermission() async {
    Permission permission = Permission.microphone;

    showPublicPermissionDialog(
        Get.context!, '“Mika”获取你的麦克风权限以用于许愿', '', '', false, () {}, () {});

    int startTime = DateTime.now().millisecondsSinceEpoch;
    final isGranted = await PermissionUtil.invokePermission(permission);
    if (isGranted) {
      closePublicPermissionDialog();
    } else {
      if ((DateTime.now().millisecondsSinceEpoch - startTime) < 500) {
        showPublicPermissionDialog(
            Get.context!, '“Mika”获取你的麦克风权限以用于许愿', '不允许', '去设置', true, () {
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

  /// --------------------------------------------------吹蜡烛动画相关
  /// 初始化吹蜡烛Lottie动画
  void initExtinguishAnimation() {
    state.extinguishAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
  }

  /// 启动吹蜡烛动画
  void startExtinguishAnimation() {
    state.extinguishAnimationController.forward();
  }

  /// --------------------------------------------------Mika许愿完动画相关
  /// 初始化Mika许愿Lottie动画
  void initBlowAnimation() {
    state.blowAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
  }

  /// 启动Mika许愿动画
  void startBlowAnimation() {
    state.blowAnimationController.forward();
  }

  /// --------------------------------------------------撒花动画相关
  /// 初始化撒花Lottie动画
  void initSprinkleFlowersAnimation() {
    state.sprinkleFlowersAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
  }

  /// 启动撒花动画
  void startSprinkleFlowersAnimation() {
    state.sprinkleFlowersAnimationController.forward();
  }

  /// --------------------------------------------------其他
  /// 跳过
  void skip() {
    state.isWishComplete.value = true;
    state.isSkip.value = true;
  }

  /// 返回
  /// isComplete：是否是完成节日流程返回，true是，false否
  void back(bool isComplete) {
    fireGlobalEvent(FullWeekCompleteEvent(isComplete));
    Get.until((route) => route.settings.name == Routes.home);
  }

  /// 撒花
  void sprinkleFlowers() {
    if(!state.isStartBlow.value){
      state.isStartBlow.value = true;
      startSprinkleFlowersAnimation();
    }

    Api.post((client) {
      return client.festivalFinish(state.mikaFestivalItem.value!.id!);
    }).then((result) async {
      Get.find<UserManager>().calculateUnRedStoryAndFootstepNum("footstep");
      final awards = result?.awards;
      if (awards?.isNotEmpty == true) {
        Get.find<MainPageLogic>().popHandler.addAwards(awards!);
        final fishAwards = awards.firstWhereOrNull((item) => item.type == "fish");
        reportAwardFish("情感化小游戏奖励", fishAwards);
        reportAwardFurniture("情感化小游戏奖励", awards);
      }
      completeFestival();
      Future.delayed(const Duration(milliseconds: 1500), () {
        back(true);
      });
    });
  }

  /// 完成节日-清除满周缓存
  void completeFestival() {
    final myFestivals = MySPUtil.get("myFestivals");
    final Map<String, dynamic> data = jsonDecode(myFestivals);
    final MikaFestivalsBean bean = MikaFestivalsBean.fromJson(data);

    for (var i = 0; i < bean.items!.length; i++) {
      if (bean.items![i].type == 'week') {
        bean.items!.removeAt(i);
      }
    }

    if(bean.items!.isNotEmpty){
      MySPUtil.set("myFestivals", json.encode(bean));
      globalStoreData.festival.value = json.encode(bean);
    }else{
      MySPUtil.remove("myFestivals");
      globalStoreData.festival.value = '';
    }
    fireGlobalEvent(HomeFestivalRefreshEvent());
  }
}
