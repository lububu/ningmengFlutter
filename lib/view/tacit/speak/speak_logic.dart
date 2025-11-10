import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';

import '../../../app.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../event/home_refresh_event.dart';
import '../../../net/api.dart';
import '../../../user/user_center.dart';
import 'speak_state.dart';

class SpeakLogic extends GetxController {
  final SpeakState state = SpeakState();
  final userManager = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();

    // 刷新列表数据
    state.refreshSubscription =
        App.eventBus.on<SpeakPageRefreshEvent>().listen((event) async {
          await onSpeakRefresh();
          state.speakScrollController.jumpTo(0);
        });
  }

  @override
  void onClose() {
    super.onClose();
    state.refreshController.dispose();
    state.speakScrollController.dispose();
    state.refreshSubscription.cancel();
  }

  /// 获取你说我猜列表
  doHttpGetTacitSpeakListToPage() {
    Api.post((client) {
      return client.listMikaTacitAudio(
          state.speakPageNum.value, state.speakPageSize);
    }).then((result) async {
      if (state.speakPageNum.value == 1) {
        state.speakBeanList.value = result?.items ?? [];
        state.refreshController.refreshCompleted(resetFooterState: true);
      } else {
        if (result!.items.isNotEmpty) {
          state.speakBeanList.addAll(result.items);
          state.refreshController.loadComplete();
        } else {
          state.refreshController.loadNoData();
        }
      }
      state.speakBeanList.refresh();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 你演我猜下拉刷新
  onSpeakRefresh() async {
    App.eventBus.fire(RefreshTacitEvent());
    state.speakPageNum.value = 1;
    await doHttpGetTacitSpeakListToPage();
  }

  /// 你演我猜上拉加载
  onSpeakLoad() async {
    state.speakPageNum.value = state.speakPageNum.value += 1;
    await doHttpGetTacitSpeakListToPage();
  }

  /// 获取发起人
  String getSpeakSetUserName(int index) {
    var name = "";
    if(userManager.user?.code == state.speakBeanList[index].userCode){
      name = userManager.user?.name ?? "";
    }else{
      name = userManager.user?.other_user?.name ?? "";
    }
    return name;
  }

  /// 获取答题方
  String getSpeakAnswerUserName(int index) {
    var name = "";
    if(userManager.user?.code == state.speakBeanList[index].userCode){
      name = userManager.user?.other_user?.name ?? "";
    }else{
      name = userManager.user?.name ?? "";
    }
    return name;
  }

}
