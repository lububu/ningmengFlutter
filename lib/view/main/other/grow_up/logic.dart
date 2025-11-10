import 'dart:async';

import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/net/api.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:mika/utils/utils.dart';
import 'package:vibration/vibration.dart';

import '../../../../user/user_center.dart';
import '../../main/logic.dart';
import 'state.dart';

class GrowUpLogic extends GetxController {
  final GrowUpState state = GrowUpState();

  UserManager userManager = Get.find<UserManager>();
  StreamSubscription? _subscription;
  late String myCacheKey;
  var startTime = DateTime.now().millisecondsSinceEpoch;

  @override
  void onInit() {
    super.onInit();
    final level = userManager.user?.mika?.level ?? 1;
    final inviter = userManager.user?.mika?.inviter ?? true;
    ssReportSSEEvent("growth_im", parameters: {
      "grade": userManager.user?.getLevelWord(),
      "role": inviter ? "咪" : "龟",
    });
    myCacheKey = "my_jigsaw_${userManager?.user?.mika?.mika_no ?? ""}_${level}";
    if (level == 1) {
      state.resultImg.value = assetPath("jagsaw_1_all.png");
      state.imgList.value = [
        assetPath("jagsaw_1_top_1.png"),
        assetPath("jagsaw_1_top_2.png"),
        assetPath("jagsaw_1_top_3.png"),
        assetPath("jagsaw_1_top_4.png"),
        assetPath("jagsaw_1_top_5.png"),
        assetPath("jagsaw_1_top_6.png"),
      ];
    } else {
      state.resultImg.value = assetPath("jagsaw_2_all.png");
      state.imgList.value = [
        assetPath("jagsaw_2_top_1.png"),
        assetPath("jagsaw_2_top_2.png"),
        assetPath("jagsaw_2_top_3.png"),
        assetPath("jagsaw_2_top_4.png"),
        assetPath("jagsaw_2_top_5.png"),
        assetPath("jagsaw_2_top_6.png"),
      ];
    }
    final nextLevel = level + 1;
    var word = "";
    if (nextLevel == 1) {
      state.levelWord.value = "幼儿期";
      word = "可恶！Mika大脑被不知名病毒攻击陷入停机状态(ー`´ー)";
    } else if (nextLevel == 2) {
      state.levelWord.value = "少年期";
      word = [
        "可恶！Mika大脑被不知名病毒攻击陷入停机状态(ー`´ー)",
        "咦（摸摸脑袋）{together_name}我的脑子它...刚刚离家出走了！",
        "游戏易如反掌，{together_name}请carry全场！",
        "恭喜解锁稀有状态版Mika：智商电量0%！靠你们啦~",
        "阿巴阿巴这对我来说太简单了，考验你们的时候到了(*/ω＼*)",
        "我绞尽脑汁想，我嚼嚼嚼（嗑瓜子）真香啊",
        "嘘！有没有闻到什么味道？是我大脑思考过度糊掉啦( *⊙~⊙)",
        "小Mika不才，脑袋空空哒，这只能靠你们啦ヾ(•ω•`。)",
        "为什么这里还是空空的！（尖叫着双手抱头，但手短短没抱到）",
        "脑温异常！脑温异常！CPU给我干烧了",
      ].random();
    } else if (nextLevel == 3) {
      state.levelWord.value = "青年期";
      word = [
        "（摇旗呐喊）加油努力冲冲冲——",
        "老登准备好面对这次的考验了吗（歪嘴笑）",
        "是时候展现真正的技术了！上吧！",
        "{together_name}我相信你一定可以完成这个的（飞吻）",
        "天生我材必有用，{together_name}你们是最棒的！",
        "窝最厉害最聪明的{together_name}，窝就安心把这个交给你们完成了~",
        "（拿起锄头挖地）答案躲在哪里了？速速出现",
        "{together_name}是最强哒最棒哒，拿下这个不在话下~",
        "{together_name}快点吧，我等得花儿都谢了",
        "{together_name}，你们指定行！",
      ].random();
    } else {
      state.levelWord.value = "成年期";
      word = "（摇旗呐喊）加油努力冲冲冲——";
    }
    state.tipsWord.value = replaceName(word);
    if (userManager.user?.mika?.inviter == true) {
      state.meIndex.value = [0, 2, 4];
      state.otherIndex.value = [1, 3, 5];
    } else {
      state.meIndex.value = [1, 3, 5];
      state.otherIndex.value = [0, 2, 4];
    }
    final myJigsaw = userManager.myExtraData[myCacheKey];
    if (myJigsaw is List) {
      state.meFixIndex.value = myJigsaw.cast<int>();
    }
    final otherJigsaw = userManager.otherExtraData[myCacheKey];
    if (myJigsaw is List) {
      state.meFixIndex.value = myJigsaw.cast<int>();
    }
    if (otherJigsaw is List) {
      state.otherFixIndex.value = otherJigsaw.cast<int>();
    }
    _subscription = userManager.otherExtraData.listen(_otherJagsawChange);

    state.totalCount.value =
        state.meFixIndex.value.length + state.otherFixIndex.value.length;
    state.showGuide.value = state.meFixIndex.value.length < 3;
    handleResult();
  }

  onResume() {
    userManager.loadOtherExtraData();
  }

  onPause() {}

  _otherJagsawChange(Map<String, dynamic> map) {
    final otherJigsaw = map[myCacheKey];
    if (otherJigsaw is List) {
      state.otherFixIndex.value = otherJigsaw.cast();
      state.totalCount.value =
          state.meFixIndex.value.length + state.otherFixIndex.value.length;
    }
    handleResult();
  }

  @override
  void onClose() {
    _subscription?.cancel();
    ssReportSSEEvent("growth_end", parameters: {
      "#duration": (DateTime.now().millisecondsSinceEpoch - startTime) / 1000
    });
    super.onClose();
  }

  @override
  void dispose() {
    super.dispose();
  }

  // 新增方法：处理拖拽结束
  void onDragEnded(int index) async {
    state.meFixIndex.value.add(index);
    state.meFixIndex.refresh();
    state.totalCount.value =
        state.meFixIndex.value.length + state.otherFixIndex.value.length;
    userManager.myExtraData[myCacheKey] = state.meFixIndex.value;
    final inviter = userManager.user?.mika?.inviter ?? true;
    ssReportSSEEvent("growth_rate", parameters: {
      "grade": userManager.user?.getLevelWord(),
      "role": inviter ? "咪" : "龟",
      "rate": state.meFixIndex.value.length
    });
    _shake();
    await userManager.saveMyExtraData();
    MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_JAGSAW);
    handleResult();
  }

  _shake() async {
    if (await Vibration.hasVibrator() == true) {
      if (await Vibration.hasAmplitudeControl() == true) {
        Vibration.vibrate(duration: 500, amplitude: 255);
      } else {
        Vibration.vibrate(duration: 500); // 振动500毫秒
      }
    }
  }

  void handleResult() {
    if (state.totalCount.value > 5) {
      Api.post((client) => client.levelUp()).then((v) {
        /*if (v != null) {
          ssReportSSEEvent("growth_suc");
        }*/
      }).catchError((e) {
        MyToastUtil.showFormalToast("网络开小差了");
      });
    }
  }
}
