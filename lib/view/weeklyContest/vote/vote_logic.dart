import 'dart:async';

import 'package:get/get.dart';

import '../../../core/utils/my_toast_util.dart';
import '../../../dialog/gain_rewards_dialog.dart';
import '../../../message/message_manager.dart';
import '../../../net/api.dart';
import '../../../user/user_center.dart';
import '../../../utils/Analytics.dart';
import '../weekly_contest_main_logic.dart';
import 'vote_state.dart';

class VoteLogic extends GetxController {
  final VoteState state = VoteState();
  WeeklyContestMainLogic get weeklyContestMainLogic => Get.find<WeeklyContestMainLogic>();
  final UserManager userManager = Get.find<UserManager>();

  /// 倒计时定时器
  Timer? _countdownTimer;

  @override
  void onInit() {
    super.onInit();

    doHttpGetVoteDetail();
  }

  @override
  void onClose() {
    super.onClose();
    _countdownTimer?.cancel();
  }

  /// 获取人气投票详情
  void doHttpGetVoteDetail(){
    Api.post((client) {
      return client.voteDetail(weeklyContestMainLogic.state.competitionList[1].id ?? 0);
    }).then((result) async {
      state.detailBean.value = result;
      ssReportSSEEvent("subject_game_im",
          parameters: {"page_name":"人气投票",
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

  /// 领取投票奖励
  doHttpTakeVotedAward(int awardId) {
    Api.post((client) {
      return client.takeVotedAward(state.detailBean.value?.activity?.id ?? 0,awardId);
    }).then((result) async {
      ssReportSSEEvent("vote_gift_suc",
          parameters: {"subject_name": state.detailBean.value?.activity?.name ?? ''});
      state.detailBean.update((value){
        value?.voteUser?.takenAwardIds?.add(awardId);
      });
      showGainRewardsDialog(result!.awards![0], endAction: (msg) {
        if(result.awards?[0].type == 'fish'){
          userManager.loadFishCount();
          userManager.modifyProperty();
        }else if(result.awards?[0].type == 'stone'){
          userManager.loadFishCount();
          userManager.modifyProperty();
          MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_STONE_STORE);
        }
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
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
      doHttpGetVoteDetail();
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
