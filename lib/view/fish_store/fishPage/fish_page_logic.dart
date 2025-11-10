import 'package:get/get.dart';
import 'package:mika/bean/sign_contract_result.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/ad_coupon_use_dialog.dart';
import 'package:mika/utils/collection_extention.dart';

import '../../../app.dart';
import '../../../bean/day_task_bean.dart';
import '../../../dialog/diamond_to_fish_dialog.dart';
import '../../../dialog/gain_rewards_dialog.dart';
import '../../../dialog/public_dialog.dart';
import '../../../event/home_refresh_event.dart';
import '../../../main.dart';
import '../../../message/message_manager.dart';
import '../../../net/api.dart';
import '../../../user/user_center.dart';
import '../../../utils/Analytics.dart';
import '../../../utils/channel/ad_utils.dart';
import '../../../utils/report_utils.dart';
import '../../main/main/other/main_pop_handler.dart';
import '../diamondPage/diamond_page_logic.dart';
import '../logic.dart';
import 'fish_page_state.dart';

class FishPageLogic extends GetxController {
  final FishPageState state = FishPageState();
  final UserManager userManager = Get.find<UserManager>();
  final fishStoreLogic = Get.find<FishStoreLogic>();

  var page = 1;
  var noMoreData = false;
  var inRequest = false;
  ToDayTask? task1;
  ToDayTask? task2;

  @override
  void onInit() {
    super.onInit();

    ssReportSSEEvent("shop_im",parameters: {"page_name":"鱼干商店","refer_entrance": fishStoreLogic.state.frontEntranceName.value});

    state.tipsWord.value = [
      "小鱼干、钻石和所有家具是你们的共同财产哦",
      "完成Mika任务清单可以获取更多小鱼干和钻石",
      "若认为小鱼干、钻石数量不对时，可以来商店看流水哦",
      "暂时只支持查看7天的流水哦"
    ].random();

    _doHttpGetListFishGoods();
    _getDayTasks();
    _requestListData();

    showPublicNetWorkProgressDialog();
    Future.wait([
    _doHttpGetListFishGoods(),
    _getDayTasks(),
    _requestListData()
    ]).then((_) {
      closeProgressDialog();
    }).catchError((e) {
      closeProgressDialog();
    });

    state.subscription = globalEvent().on<FreshFishStoreEvent>().listen((v) {
      _freshData();
    });

    state.controller.addListener(onScroll);
  }

  @override
  void onClose() {
    state.subscription?.cancel();
    state.controller.dispose();
    super.onClose();
  }

  /// 滚动到底部
  onScroll() {
    print("scroll：${state.controller.position.extentAfter}");
    if (state.controller.position.extentAfter == 0) {
      _requestListData();
    }
  }

  /// 获取钻石兑换鱼干配置
  Future<void> _doHttpGetListFishGoods() async {
    Api.post((client) {
      return client.listFishGoods();
    }).then((result) {
      state.diamondToFishItemList.value = result?.items ?? [];
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 刷新数据
  _freshData() {
    page = 1;
    noMoreData = false;
    _requestListData();
  }

  /// 关闭加载弹窗
  Future<void> closeProgressDialog() async {
    if (Get.isDialogOpen == true && Get.rawRoute?.settings.name == 'PublicNetWorkProgressDialog') {
      await Future.delayed(const Duration(milliseconds: 100));
      Get.back();
    }
  }

  /// 小鱼干流水列表
  Future<void> _requestListData() async {
    if (noMoreData || inRequest) {
      return;
    }
    inRequest = true;
    Api.postWithBase((client) => client.pageFishItems(page)).then((result) {
      inRequest = false;
      if (result?.code == 200) {
        final data = result?.data;
        if (data != null) {
          final record = data.items;
          if ((record?.length ?? 0) < 10) {
            noMoreData = true;
          }
          if (page == 1) {
            state.recordList.clear();
          }
          if (record?.isNotEmpty == true) {
            state.recordList.addAll(record!);
          }
          if (data.userMikas?.isNotEmpty == true) {
            final meCode = userManager.user?.code ?? '';
            data.userMikas?.forEach((item) {
              if (item.userCode == meCode) {
                state.meMakeFish.value = item.makeFish;
                state.meSpendFish.value = item.spendFish.abs();
              } else {
                state.otherMakeFish.value = item.makeFish;
                state.otherSpendFish.value = item.spendFish.abs();
              }
            });
          }
        }
        state.totalFish.value =
            state.meMakeFish.value + state.otherMakeFish.value;
        state.totalSpendFish.value =
            state.meSpendFish.value + state.otherSpendFish.value;
        if (state.totalFish.value > 0) {
          state.fishRewardProgress.value =
              1 - state.meMakeFish.value * 1.0 / state.totalFish.value;
        }
        if (state.totalSpendFish.value > 0) {
          state.fishSpendProgress.value =
              1 - state.meSpendFish.value * 1.0 / state.totalSpendFish.value;
        }
        page++;
      }
    }).catchError((e) {
      inRequest = false;
      print("鱼干商店出错:${e.toString()}");
    });
  }

  /// 小视频领取鱼干
  takeVideo() {
    if (task2 == null) {
      return;
    }
    canUseAdCoupon("鱼干商店领取鱼干",(value){
      if (value) {
        takeTask(task2!,"video");
        ssReportSSEEvent('Ad_free_suc', parameters: {
          'advertising_name': '鱼干商店',
          'number_remaining': '${globalStoreData.mProperty.value?.adCoupon ?? 0}'
        });
      }else{
        ssReportSSEEvent('ad_request_user',
            parameters: {'advertising_name': '鱼干商店', 'advertising_type': '激励广告'});
        AdUtils.showAdWithExtra('鱼干商店', (model) {
          takeTask(task2!,"video");
        }, (code, msg) {
        });
      }
    });

  }

  /// 直接领取鱼干
  takeFish() {
    if (task1 != null) {
      takeTask(task1!,"fish");
    }
  }

  /// 完成任务（直接领取鱼干或小视频领取鱼干）
  takeTask(ToDayTask task, String type) {
    if (task.id == null) {
      return;
    }
    Api.post((client) {
      return client.completeTask(task.id!);
    }).then((result) async {
      if (result?.awards?.isNotEmpty == true) {
        if (task.award?.type == "furniture") {
          if (task.type == "ad") {
            ssReportSSEEvent("ad_award_get", parameters: {
              "advertising_name": "鱼干商店",
              "award": "${task.award?.furniture?.name}"
            });
          }
        } else if (task.award?.type == "fish") {
          if (task.type == "ad") {
            ssReportSSEEvent("ad_award_get", parameters: {
              "advertising_name": "鱼干商店",
              "award": "小鱼干${task.award?.count}"
            });
          }
        }
        reportAwardsFish("鱼干商店", result?.awards);
        reportAwardFurniture("鱼干商店", result?.awards);
        _freshData();
        _getDayTasks();
        userManager.loadFishCount();
        if(type == 'fish'){
          userManager.loadRedPointData();
        }
        final first = result?.awards?.first;
        MessageManager.syncStatusMessage(
            MessageManager.MESSAGE_FRESH_FISH_STORE);
        if (first != null) {
          showAwardResult(first, (msg) {});
        }
      }
    }).catchError((e) {});
  }

  /// 获取每日任务（直接领取鱼干或小视频领取鱼干）
  Future<void> _getDayTasks() async {
    Api.post((client) {
      return client.getDayTasks();
    }).then((result) {
      final takeIds = result?.userTaskIds;
      final items = result?.items?.where((item) => (item.place == "shop"));
      items?.forEach((element) {
        if (element.type == "take") {
          state.fishCount.value = element.award?.count ?? 0;
          state.fishIsTake.value = (takeIds?.contains(element.id) == true);
          task1 = element;
        }
        if (element.type == "ad") {
          state.videoRewardCount.value = element.award?.count ?? 0;
          state.videoIsTake.value = (takeIds?.contains(element.id) == true);
          if (!state.videoIsTake.value) {
            ssReportSSEEvent("ad_entrance_im",
                parameters: {"advertising_name": "鱼干商店","advertising_type":"激励"});
          }
          task2 = element;
        }
      });
    }).catchError((e) {});
  }

  /// 兑换
  void exchange(int index) {
    if (globalStoreData.mProperty.value!.stones! < state.diamondToFishItemList[index].stone) {
      MyToastUtil.showFormalToast('钻石不足，去钻石商店看看吧');
      return;
    }
    showDiamondToFishDialog(state.diamondToFishItemList[index], (){
      var returnFish = state.diamondToFishItemList[index].fish;

      showGainRewardsDialog(Awards('fish',count: returnFish), isTo: false, endAction: (msg) {
        MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_STONE_STORE);
        globalEvent().fire(FreshStoneStoreEvent());
        /*userManager.modifyProperty();
        MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_STONE_STORE);
        _freshData();*/
      });
    });
  }
}
