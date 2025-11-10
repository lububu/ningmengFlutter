import 'dart:async';
import 'dart:math';

import 'package:get/get.dart';
import 'package:mika/app.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/event/home_refresh_event.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:mika/utils/utils.dart';

import '../../../../net/api.dart';
import 'state.dart';

class EggLogic extends GetxController {
  final EggState state = EggState();

  StreamSubscription? _subscription;

  UserManager userManager = Get.find<UserManager>();
  late String count_key;
  var startTime = DateTime.now().millisecondsSinceEpoch;

  @override
  void onInit() {
    super.onInit();
    count_key = 'egg_count_${userManager.user?.mika?.mika_no ?? ""}';
    state.meClickCount.value = userManager.myExtraData[count_key] ?? 0;
    state.otherClickCount.value = userManager.otherExtraData[count_key] ?? 0;
    _calTotalCount();
    final word = [
      "开门呐开门呐，我知道你在听，快快加油让我破壳出去陪你玩(⺣◡⺣)♡",
      "你这个天生丽质倾国倾城眉清目秀才貌双全超凡脱俗霁月光风的超级无敌大好人，321帮我破壳！",
      "小Mika不才，未能独自破壳，请{together_name}帮忙，红豆泥阿里嘎多(〃'▽'〃)",
      "天上的星星不说话，蛋里的Mika叫{together_name}，快来帮我破开这个厚厚的壳，我想出来见你们呀",
      "{together_name}(◍ ´꒳` ◍)快帮人家破壳！人家自己做不到，需要你们的帮忙，求求惹(`^´) （不忍心拒绝的吧）！！！",
      "咚咚咚{together_name}有空的话快快帮我破壳，我想出来见泥萌QAQ",
    ].random();
    state.tipsWord.value = replaceName(word);
    _subscription =
        globalEvent().on<ClickEggChangeEvent>().listen(onOtherClickEggData);
    if (state.totalCount.value >= 6) {
      handleClick(isOtherClick: true);
    }else{
      freshExtraData();
    }
    ssReportSSEEvent("egg_im");

  }

  freshExtraData() async {
    var results = await Future.wait(
        [userManager.loadMyExtraData(), userManager.loadOtherExtraData()]);

    state.meClickCount.value = userManager.myExtraData[count_key] ?? 0;
    state.otherClickCount.value = userManager.otherExtraData[count_key] ?? 0;
    _calTotalCount();
    if (state.totalCount.value >= 6) {
      handleClick(isOtherClick: true);
    }
  }

  void onOtherClickEggData(ClickEggChangeEvent event) async {
    final otherCount =
        (userManager.otherExtraData.value[count_key] as int?) ?? 0;
    if (otherCount != state.otherClickCount.value) {
      state.otherClickCount.value = otherCount;
      _calTotalCount();
      handleClick(isOtherClick: true);
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void onClose() {
    _subscription?.cancel();
    final duration = DateTime.now().millisecondsSinceEpoch - startTime;
    ssReportSSEEvent("egg_end", parameters: {"#duration": duration / 1000});
    super.onClose();
  }

  clickEgg() async {
    if (state.meClickCount.value >= 3 && state.otherClickCount.value < 3) {
      MyToastUtil.showFormalToast("双生星石孕育的宠物，\n需要两人共同努力才能孵化哦");
      return;
    }
    final count = state.meClickCount.value + 1;
    userManager.myExtraData[count_key] = count;

    ssReportSSEEvent("egg_rate", parameters: {
      "rate": count,
      "role": (userManager.user?.mika?.inviter == true) ? "咪" : "龟"
    });
    final saveSuccess = await userManager.saveMyExtraData();

    if (saveSuccess == true) {
      state.meClickCount.value = count;
      _calTotalCount();
      handleClick();
    } else {
      MyToastUtil.showFormalToast("破蛋似乎失败了，请再试一次呢");
      state.meClickCount.value = count - 1;
      userManager.myExtraData[count_key] = count - 1;
    }
  }

  _calTotalCount() {
    state.totalCount.value =
        min(state.meClickCount.value + state.otherClickCount.value, 6);
  }

  void handleClick({bool isOtherClick = false}) async {
    if (!isOtherClick) {
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_CLICK_EGG);
    }
    if (state.meClickCount.value < 3 || state.otherClickCount.value < 3) {
      return;
    }

    await Future.delayed(const Duration(milliseconds: 1500));

    ///播放动画
    Api.post((client) {
      return client.hatch();
    }).then((v) {
      if (v != null) {
        // ssReportSSEEvent("egg_suc");
        userManager.updateUserinfo();
      }
    }).catchError((e) {
      print("破壳:${e.toString()}");
      if (e is RequestFailException) {
      } else {
        MyToastUtil.showFormalToast("网络似乎出错啦，请再试一次");
      }
      state.meClickCount.value -= 1;
      userManager.myExtraData[count_key] = state.meClickCount.value;
    });
  }
}
