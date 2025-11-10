import 'package:get/get.dart';
import 'package:mika/utils/Analytics.dart';

import '../../../core/utils/my_toast_util.dart';
import '../../../dialog/grow_footprint_dialog.dart';
import '../../../main.dart';
import '../../../net/api.dart';
import '../../../route/Routes.dart';
import '../../../user/user_center.dart';
import 'time_machine_home_state.dart';

class TimeMachineHomeLogic extends GetxController {
  final TimeMachineHomeState state = TimeMachineHomeState();
  final UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  /// 合并等待完成
  void loadData() {
    Future.wait([
      doHttpGetNewFootsteps(),
      doHttpGetNewMikaTales(),
    ]).then((_) {
      var count = 0;
      if (state.newFootstepList.value.length >= 1) {
        count++;
      }
      if (state.newTaleList.value.length >= 1) {
        count++;
      }
      state.pageCount.value = count;
    }).catchError((e) {
      _handleError(e);
    });
  }

  /// 获取成长足迹列表
  Future<void> doHttpGetNewFootsteps() async {
    try {
      final result = await Api.post((client) => client.newFootsteps());
      state.newFootstepList.value = result?.items ?? [];
    } catch (e) {
      _handleError(e);
    }
  }

  /// 获取故事列表
  Future<void> doHttpGetNewMikaTales() async {
    try {
      final result = await Api.post((client) => client.newMikaTales());
      state.newTaleList.value = result?.items ?? [];
    } catch (e) {
      _handleError(e);
    }
  }

  /// 完成成长足迹
  doHttpFinishFootstep(int index) {
    final data = state.newFootstepList.value[index];
    Api.post((client) {
      return client.finishFootstep(data.id!);
    }).then((result) async {
      ssReportSSEEvent("special_im", parameters: {"touch" :"时光机触发", "type" : "成长足迹", "short" :data.name});
      showGrowFootprintDialog(state.newFootstepList.value[index],
          content: "新的足迹", endAction: (msg){
            state.newFootstepList.value.removeAt(index);
            state.newFootstepList.refresh();
            if(state.newFootstepList.value.isEmpty){
              Get.back();
            }
          });
    }).catchError((e) {
      _handleError(e);
    });
  }

  /// 完成故事
  doHttpFinishTale(int index) {
    final data = state.newTaleList.value[index];
    Api.post((client) {
      return client.finishTale(data.id!);
    }).then((result) async {
      userCenter.calculateUnRedStoryAndFootstepNum("tales");
      ssReportSSEEvent("special_im", parameters: {"touch" :"时光机触发", "type" : "四格漫画", "short" :data.name});
      Get.toNamed(Routes.comic, arguments: state.newTaleList.value[index])?.then((value){
        state.newTaleList.value.removeAt(index);
        state.newTaleList.refresh();
        if(state.newTaleList.value.isEmpty){
          Get.back();
        }
      });
    }).catchError((e) {
      _handleError(e);
    });
  }

  /// 统一错误处理
  void _handleError(dynamic e) {
    if (e is RequestFailException) {
      MyToastUtil.showFormalToast(e.msg);
    } else {
      MyToastUtil.showFormalToast('网络请求出错辣~');
    }
  }
}
