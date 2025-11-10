import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../core/utils/my_toast_util.dart';
import '../../../net/api.dart';
import '../../../user/user_center.dart';
import '../../../utils/Analytics.dart';
import '../weekly_contest_main_logic.dart';
import 'competition_state.dart';

class CompetitionLogic extends GetxController {
  final CompetitionState state = CompetitionState();
  WeeklyContestMainLogic get weeklyContestMainLogic => Get.find<WeeklyContestMainLogic>();
  final userCenter = Get.find<UserManager>();

  /// 倒计时定时器
  Timer? _countdownTimer;

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    doHttpGetCompetitionDetail();
  }

  @override
  void onClose() {
    super.onClose();
    _countdownTimer?.cancel();
  }

  /// 获取周赛详情
  void doHttpGetCompetitionDetail(){
    Api.post((client) {
      return client.joinDetail(weeklyContestMainLogic.state.competitionList[1].id ?? 0);
    }).then((result) async {
      state.detailBean.value = result;
      ssReportSSEEvent("subject_game_im",
          parameters: {"page_name":"主题周赛",
            "subject_name":state.detailBean.value?.activity?.name ?? ""}
      );
      _startCountdown();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 获取按钮文案
  String getButtonText() {
    String text = '';
    if(state.detailBean.value != null){
      if(state.detailBean.value!.joinUser != null && state.detailBean.value!.joinUser!.img != ''){
        text = '查看投稿';
      }else{
        text = '参赛';
      }
    }
    return text;
  }

  /// 开始倒计时
  void _startCountdown() {
    // 立即更新一次
    _updateCountdown();
    // 每秒更新一次
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateCountdown();
    });
  }

  /// 更新倒计时文本
  void _updateCountdown() {
    if (state.detailBean.value == null) return;

    final now = DateTime.now();
    final endTime = DateTime.fromMillisecondsSinceEpoch(state.detailBean.value?.activity?.endTime ?? 0);

    // 如果当前时间已经超过结束时间，停止倒计时
    if (now.isAfter(endTime)) {
      _countdownTimer?.cancel();
      state.countdownText.value = '';
      return;
    }

    // 计算剩余时间
    final difference = endTime.difference(now);

    // 格式化倒计时文本
    state.countdownText.value = _formatCountdown(difference);

    if (difference.isNegative || difference.inSeconds == 0) {
      // 活动结束，刷新数据
      _countdownTimer?.cancel();
      state.countdownText.value = '';
      doHttpGetCompetitionDetail();
    }
  }

  /// 格式化倒计时文本
  String _formatCountdown(Duration duration) {
    if (duration.isNegative) {
      return "";
    }

    final totalSeconds = duration.inSeconds;

    // ≥1天
    if (totalSeconds >= 86400) {
      final days = totalSeconds ~/ 86400;
      final hours = (totalSeconds % 86400) ~/ 3600;
      return "${days.toString().padLeft(2, '0')}天${hours.toString().padLeft(2, '0')}时";
    }
    // ≥1小时
    else if (totalSeconds >= 3600) {
      final hours = totalSeconds ~/ 3600;
      final minutes = (totalSeconds % 3600) ~/ 60;
      return "${hours.toString().padLeft(2, '0')}时${minutes.toString().padLeft(2, '0')}分";
    }
    // ≥1分钟
    else if (totalSeconds >= 60) {
      final minutes = totalSeconds ~/ 60;
      final seconds = totalSeconds % 60;
      return "${minutes.toString().padLeft(2, '0')}分${seconds.toString().padLeft(2, '0')}秒";
    }
    // <1分钟
    else {
      return "$totalSeconds秒";
    }
  }
}
