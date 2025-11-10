import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../bean/amway_list_bean.dart';
import '../../../constant/ColorUtil.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../dialog/gain_rewards_dialog.dart';
import '../../../dialog/marketing_audit_failed_dialog.dart';
import '../../../dialog/marketing_video_number_dialog.dart';
import '../../../net/api.dart';
import '../../../route/Routes.dart';
import '../../../user/user_center.dart';
import '../../../utils/Analytics.dart';
import '../../../utils/launcher_util.dart';
import '../../../utils/report_utils.dart';
import 'maketing_page_view_state.dart';

class MaketingPageViewLogic extends GetxController with WidgetsBindingObserver{
  final UserManager userManager = Get.find<UserManager>();
  final int platformIndex;
  final AmwayItem item;
  final String platformName;

  MaketingPageViewLogic(
      {required this.platformIndex,
      required this.item,
      required this.platformName});

  final MaketingPageViewState state = MaketingPageViewState();

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    state.item.value = item;
    state.taskList.value = item.tasks ?? [];
    state.platformName.value = platformName;
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState appLifecycleState) {
    if (appLifecycleState == AppLifecycleState.resumed) {
      if (state.isClickFollow.value) {
        doHttpFollow(state.followIndex.value);
      }
    }
  }

  /// 获取每个活动奖励按钮的类型
  String getBtnStr(int index) {
    String str = '';
    switch (index) {
      case 0:
        str = 'publish';
        break;
      case 1:
        str = 'publishSeven';
        break;
      case 2:
        str = 'follow';
        break;
      case 3:
        str = 'likesome';
        break;
    }
    return str;
  }

  /// 领取奖励
  void doHttpReceiveReward(int index, String type) {
    Api.post((client) {
      return client.takeAmwayTaskReward(state.taskList[index].id!);
    }).then((result) {
      showGainRewardsDialog(result!.awards![0], endAction: (msg) {
        state.taskList[index].status = 3;
        state.taskList.refresh();

        userManager.loadFishCount();
        reportAwardsFish(type,result.awards);
        reportAwardFurniture("裂变奖励", result.awards);
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 完成关注
  void doHttpFollow(int index) {
    Api.post((client) {
      return client.finishFollow(state.taskList[index].id!);
    }).then((result) {
      state.taskList[state.followIndex.value].status = 1;
      state.taskList.refresh();
      state.isClickFollow.value = false;
      state.followIndex.value = 0;
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// item点击
  /// publish：发布、publishSeven: 发布x天、follow：关注、likesome：点赞超xx
  void itemClick(String type, int status, int index) {
    /// -1：待提交、0：审核中、1：审核通过（待领取）、2：审核失败、3：已领取
    switch (type) {
      case "publish":
        switch (status) {
          case -1:
            // 去提交
            _reportClick("发布即领取", "去提交");
            Get.toNamed(Routes.marketingSubmit, parameters: {
              'isShowFailed': 'false',
            },arguments: {'amwayItem': state.item.value, 'task': state.item.value!.tasks![index]})?.then((value) {
              if (null != value) {
                state.taskList[index].status = 0;
                state.taskList[1].status = 0;
                state.taskList.refresh();
              }
            });
            break;
          case 0:
            // 审核中
            _reportClick("发布即领取", "审核中");
            MyToastUtil.showFormalToast('审核通过即可领取哦');
            break;
          case 1:
            // 审核通过（待领取）
            _reportClick("发布即领取", "待领取");
            doHttpReceiveReward(index,"裂变发布奖励");
            break;
          case 2:
            // 审核失败
            _reportClick("发布即领取", "审核失败");
            Get.toNamed(Routes.marketingSubmit, parameters: {
              'isShowFailed': 'true',
            },arguments: {'amwayItem': state.item.value, 'task': state.item.value!.tasks![index]})?.then((value) {
              if (null != value) {
                state.taskList[index].status = 0;
                state.taskList[1].status = 0;
                state.taskList.refresh();
              }
            });
            break;
          case 3:
            // 已领取
            _reportClick("发布即领取", "已领取");
            MyToastUtil.showFormalToast('已经领取过啦');
            break;
        }
        break;
      case "publishSeven":
        switch (status) {
          case -1:
            // 待提交
            _reportClick("发布7天领取", "去提交");
            MyToastUtil.showFormalToast('审核通过即可领取哦');
            break;
          case 0:
            // 审核中
            _reportClick("发布7天领取", "审核中");
            MyToastUtil.showFormalToast('审核通过即可领取哦');
            break;
          case 1:
            // 审核通过（待领取）
            _reportClick("发布7天领取", "待领取");
            doHttpReceiveReward(index,"裂变发布7天奖励");
            break;
          case 2:
            // 审核失败
            _reportClick("发布7天领取", "审核失败");
            MyToastUtil.showFormalToast('审核失败啦，请到第一个任务查看原因嗷');
            break;
          case 3:
            // 已领取
            _reportClick("发布7天领取", "已领取");
            MyToastUtil.showFormalToast('已经领取过啦');
            break;
        }
        break;
      case "follow":
        switch (status) {
          case -1:
            // 去关注
            _reportClick("关注领取", "去关注");
            state.followIndex.value = index;
            if(state.platformName.value == '视频号'){
              Get.dialog(
                  PopScope(
                      child: MarketingVideoNumberDialog(imgUrl: state.taskList[state.followIndex.value].qrImg!, sevaClick: (){
                        doHttpFollow(state.followIndex.value);
                      },)),
                  useSafeArea: false,
                  barrierDismissible: false,
                  barrierColor: ColorUtil.color_dialog_bg,
                  transitionDuration: const Duration(milliseconds: 300)).then((value){
              });
            }else{
              LauncherUtil.launchPlatform(Get.context!, state.platformName.value);
              state.isClickFollow.value = true;
            }
            break;
          case 1:
            // 审核通过（待领取）
            _reportClick("关注领取", "待领取");
            doHttpReceiveReward(index,"裂变关注奖励");
            break;
          case 3:
            // 已领取
            _reportClick("关注领取", "已领取");
            MyToastUtil.showFormalToast('已经领取过啦');
            break;
        }
        break;
      case "likesome":
        switch (status) {
          case -1:
            // 去提交
            _reportClick("点赞领取", "去提交");
            Get.toNamed(Routes.marketingSubmit, parameters: {
              'isShowFailed': 'false',
            },arguments: {'amwayItem': state.item.value, 'task': state.item.value!.tasks![index]})?.then((value) {
              if (null != value) {
                state.taskList[index].status = 0;
                state.taskList.refresh();
              }
            });
            break;
          case 0:
            // 审核中
            _reportClick("点赞领取", "审核中");
            MyToastUtil.showFormalToast('审核通过即可领取哦');
            break;
          case 1:
            // 审核通过（待领取）
            _reportClick("点赞领取", "待领取");
            doHttpReceiveReward(index,"裂变点赞奖励");
            break;
          case 2:
            // 审核失败
            _reportClick("点赞领取", "审核失败");
            Get.toNamed(Routes.marketingSubmit, parameters: {
              'isShowFailed': 'true',
            },arguments: {'amwayItem': state.item.value, 'task': state.item.value!.tasks![index]})?.then((value) {
              if (null != value) {
                state.taskList[index].status = 0;
                state.taskList[1].status = 0;
                state.taskList.refresh();
              }
            });
            break;
          case 3:
            // 已领取
            _reportClick("点赞领取", "已领取");
            MyToastUtil.showFormalToast('已经领取过啦');
            break;
        }
        break;
    }
  }

  _reportClick(String name, String btnState) {
    ssReportSSEEvent("fission_ck", parameters: {
      "platform": state.platformName.value,
      "name": name,
      "state": btnState}
    );
  }
}
