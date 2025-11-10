import 'dart:async';

import 'package:get/get.dart';
import 'package:mika/main.dart';

import '../../../bean/design_make_bean.dart';
import '../../../bean/exchange_bblueprint_bean.dart';
import '../../../bean/sign_contract_result.dart';
import '../../../core/utils/my_sp_util.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../dialog/vcm_drawing_dialog.dart';
import '../../../dialog/vcm_exchange_blueprint_dialog.dart';
import '../../../dialog/vcm_get_dialog.dart';
import '../../../dialog/vcm_rewards_dialog.dart';
import '../../../message/message_manager.dart';
import '../../../net/api.dart';
import '../../../route/Routes.dart';
import '../../../user/user_center.dart';
import '../../../utils/Analytics.dart';
import '../weekly_contest_main_logic.dart';
import 'workshop_state.dart';

class WorkshopLogic extends GetxController {
  final WorkshopState state = WorkshopState();
  WeeklyContestMainLogic get weeklyContestMainLogic => Get.find<WeeklyContestMainLogic>();
  final userCenter = Get.find<UserManager>();

  /// 倒计时定时器
  Timer? _countdownTimer;

  /// 免费制造定时器
  Timer? _midnightCountdownTimer;
  /// 免费制作缓存key
  final String _midnightCacheKey = "midnight_end_timestamp";

  @override
  void onInit() {
    super.onInit();
    doHttpGetCurrentActivity(isFirst: true);
  }

  @override
  onClose() {
    super.onClose();
    _countdownTimer?.cancel();
    _midnightCountdownTimer?.cancel();
  }

  /// 获取图纸工坊详情
  doHttpGetCurrentActivity({bool isFirst = false}) {
    Api.post((client) {
      return client.designDetail(weeklyContestMainLogic.state.competitionList[0].id ?? 0);
    }, isShowDialog: isFirst).then((result) async {
      state.detailBean.value = result;
      ssReportSSEEvent("subject_game_im",
          parameters: {"page_name":"图纸工坊",
            "subject_name":state.detailBean.value?.activity?.name ?? ""}
      );
      _startCountdown();
      if(state.detailBean.value?.themeActivityUser?.hasTaken == true){
        _startMidnightCountdown();
      }else{
        _resetCountdown();
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        print('----${e.toString()}');
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 是否跳过动画
  void toggleAnimation() {
    state.skipAnimation.value = !state.skipAnimation.value;
  }

  /// 免费制作按钮文案返回
  String getFreeMakeBtnText() {
    String text = '';
    if(state.detailBean.value?.themeActivityUser?.hasTaken == false){
      text = '免费制作';
    }else{
      text = '制作1次';
    }
    return text;
  }

  /// 免费制作按钮图片返回
  String getFreeMakeBtnImage() {
    String image = '';
    if(state.detailBean.value?.themeActivityUser?.hasTaken == false){
      image = state.detailBean.value?.theme?.ticketImg ?? '';
    }else{
      if((state.detailBean.value?.themeActivityUser?.coupon ?? 0) >= state.takeOneCount){
        image = state.detailBean.value?.theme?.ticketImg ?? '';
      }else{
        image = 'fish_store_img1';
      }
    }
    return image;
  }

  /// 免费制作按钮数量返回
  int getFreeMakeBtnCount() {
    int count = 0;
    if(state.detailBean.value?.themeActivityUser?.hasTaken != false){
      if((state.detailBean.value?.themeActivityUser?.coupon ?? 0) >= state.takeOneCount){
        count = 1;
      }else{
        count = state.detailBean.value?.activity?.exchangeStone ?? 0;
      }
    }
    return count;
  }

  /// 付费制作按钮图片返回
  String getPayMakeBtnImage() {
    String image = '';
    if((state.detailBean.value?.themeActivityUser?.coupon ?? 0) >= state.takeTenCount){
      image = state.detailBean.value?.theme?.ticketImg ?? '';
    }else{
      image = 'fish_store_img1';
    }
    return image;
  }

  /// 付费制作按钮数量返回
  int getPayMakeBtnCount() {
    int count = 0;
    if((state.detailBean.value?.themeActivityUser?.coupon ?? 0) >= state.takeTenCount){
      count = 10;
    }else{
      count = 10 * (state.detailBean.value?.activity?.exchangeStone ?? 0);
    }
    return count;
  }

  /// 制作，type：0免费制作，1付费制作
  void make(int type) {
    if(type == 0){
      if(getFreeMakeBtnText() == '免费制作'){
        startMake(0,1);
      }else{
        if(getFreeMakeBtnImage() == ''){
          return;
        }

        if (getFreeMakeBtnImage() == 'fish_store_img1') {
          // 钻石
          _showExchangeBlueprintDialog(1);
        } else {
          // 图纸
          final userCoupons = state.detailBean.value?.themeActivityUser?.coupon ?? 0;
          final requiredCoupons = state.takeOneCount;

          if(userCoupons >= requiredCoupons){
            startMake(1,1);
          }else{
            _showExchangeBlueprintDialog(1);
          }
        }
      }
    }else{
      if((state.detailBean.value?.themeActivityUser?.coupon ?? 0) >= state.takeTenCount){
        startMake(1,10);
      }else{
        _showExchangeBlueprintDialog(10);
      }
    }
  }

  /// 制作
  void startMake(int type, int conut) {
    showVcmDrawingDialog().then((end) {
      print("动画------0----${type}");
      if(type == 0){
        if(end != null && end){
          Api.post((client) {
            return client.freeMake(state.detailBean.value?.activity?.id ?? 0);
          }).then((result) async {
            state.detailBean.update((value){
              value?.themeActivityUser = result?.themeActivityUser;
            });

            if(state.skipAnimation.value == true){
              Future.delayed(const Duration(milliseconds: 300), () {
                showVcmGetDialog(1, result?.items ?? []).then((_){
                  ssReportSSEEvent("drawing_suc",
                      parameters: {
                        "subject_name":state.detailBean.value?.activity?.name ?? "",
                        "way":"单抽",
                        "grade":result?.items?[0].grade == 3 ? 'ssr': result?.items?[0].grade == 2 ? 'sr' : 'r',
                        "name":"${result?.items?[0].name}"}
                  );
                  doHttpGetCurrentActivity();
                  userCenter.loadMyFurniture();
                });
              });
            }else{
              // 使用唯一tag（物品ID+时间戳）
              final uniqueTag = "${result?.items?[0].id}_${DateTime.now().millisecondsSinceEpoch}";
              Get.toNamed(Routes.weeklyContestMakePage, arguments: {"designMakeBean": result?.items?[0], "uniqueTag": uniqueTag,})?.then((value) {
                Future.delayed(const Duration(milliseconds: 300), () {
                  showVcmGetDialog(1, result?.items ?? []).then((_) {
                    ssReportSSEEvent("drawing_suc",
                        parameters: {
                          "subject_name":state.detailBean.value?.activity?.name ?? "",
                          "way":"单抽",
                          "grade":result?.items?[0].grade == 3 ? 'ssr': result?.items?[0].grade == 2 ? 'sr' : 'r',
                          "name":"${result?.items?[0].name}"}
                    );
                    doHttpGetCurrentActivity();
                    userCenter.loadMyFurniture();
                  });
                });
              });
            }
          }).catchError((e) {
            if (e is RequestFailException) {
              MyToastUtil.showFormalToast(e.msg);
            } else {
              MyToastUtil.showFormalToast('网络请求出错辣~');
            }
          });
        }
      }else{
        if(end != null && end){
          Api.post((client) {
            return client.make(state.detailBean.value?.activity?.id ?? 0, conut);
          }).then((result) async {
            state.detailBean.update((value){
              value?.themeActivityUser = result?.themeActivityUser;
            });
            if(state.skipAnimation.value == true){
              Future.delayed(const Duration(milliseconds: 500), () {
                showVcmGetDialog(conut, result?.items ?? []).then((_){
                  if(conut != 10){
                    ssReportSSEEvent("drawing_suc",
                        parameters: {
                          "subject_name":state.detailBean.value?.activity?.name ?? "",
                          "way":"单抽",
                          "grade":result?.items?[0].grade == 3 ? 'ssr': result?.items?[0].grade == 2 ? 'sr' : 'r',
                          "name":"${result?.items?[0].name}"}
                    );
                  }else{
                    for (var item in result?.items ?? []) {
                      ssReportSSEEvent("drawing_suc",
                          parameters: {
                            "subject_name": state.detailBean.value?.activity?.name ?? "",
                            "way": "十抽",
                            "grade": item.grade == 3 ? 'ssr' : item.grade == 2 ? 'sr' : 'r',
                            "name": "${item.name}"
                          }
                      );
                    }
                  }
                  doHttpGetCurrentActivity();
                  userCenter.loadMyFurniture();
                });
              });
            }else{
              if(conut != 10){
                await Future.delayed(const Duration(milliseconds: 500));
                // 使用唯一tag（物品ID+时间戳）
                final uniqueTag = "${result?.items?[0].id}_${DateTime.now().millisecondsSinceEpoch}";

                Get.toNamed(
                    Routes.weeklyContestMakePage,
                    arguments: {"designMakeBean": result?.items?[0], "uniqueTag": uniqueTag,})?.then((value) {
                  if (value != null) {
                    Future.delayed(const Duration(milliseconds: 500), () {
                      showVcmGetDialog(1, result?.items ?? []).then((_){
                        ssReportSSEEvent("drawing_suc",
                            parameters: {
                              "subject_name":state.detailBean.value?.activity?.name ?? "",
                              "way":"单抽",
                              "grade":result?.items?[0].grade == 3 ? 'ssr': result?.items?[0].grade == 2 ? 'sr' : 'r',
                              "name":"${result?.items?[0].name}"}
                        );
                        doHttpGetCurrentActivity();
                        userCenter.loadMyFurniture();
                      });
                    });
                  }
                });
              }else{
                _showSequentialMakePages(result?.items ?? []);
              }
            }
          }).catchError((e) {
            if (e is RequestFailException) {
              MyToastUtil.showFormalToast(e.msg);
            } else {
              MyToastUtil.showFormalToast('网络请求出错辣~');
            }
          });
        }
      }
    });
  }

  /// 顺序显示制作页面
  void _showSequentialMakePages(List<DesignMakeItem> items) async {
    /*// 中断标志
    bool shouldBreak = false;

    for (var i = 0; i < items.length; i++) {
      // 检查中断标志
      if (shouldBreak) break;

      final uniqueTag = "${items[i].id}_${DateTime.now().millisecondsSinceEpoch}";

      // 等待页面返回结果
      await Future.delayed(Duration(milliseconds: i > 0 ? 1000 : 0));
      final result = await Get.toNamed(
        Routes.weeklyContestMakeLoopPage,
        arguments: {
          "designMakeBean": items[i],
          "uniqueTag": uniqueTag,
        },
      );

      // 设置标志并跳出循环
      if (result == true) {
        shouldBreak = true;
      }
    }*/
    // 等待页面返回结果
    final result = await Get.toNamed(
      Routes.weeklyContestMakeLoopPage,
      arguments: {
        "designMakeBeanList": items,
      },
    );

    // 循环结束后显示结果弹窗（无论是否中断）
    Future.delayed(const Duration(milliseconds: 500), () {
      showVcmGetDialog(10, items).then((_){
        ssReportSSEEvent("drawing_suc",
            parameters: {
              "subject_name":state.detailBean.value?.activity?.name ?? "",
              "way":"十抽",
              "grade":items[0].grade == 3 ? 'ssr': items[0].grade == 2 ? 'sr' : 'r',
              "name":"${items[0].name}"}
        );
        doHttpGetCurrentActivity();
        userCenter.loadMyFurniture();
      });
    });
  }

  /// 兑换图纸弹窗
  void _showExchangeBlueprintDialog(int exchangeConut) {
    showVcmExchangeBlueprintDialog(
      state.detailBean.value?.activity?.id ?? 0,
      state.detailBean.value?.activity?.name ?? '',
      state.detailBean.value?.theme?.ticketImg ?? '',
      exchangeConut,
      state.detailBean.value?.activity?.exchangeStone ?? 0,
      state.detailBean.value?.themeActivityUser?.coupon ?? 0
    ).then((value){
      if(value != null){
        var ebb = value['bean'] as ExchangeBblueprintBean;
        var exchangeNum = value['exchangeNum'];
        Future.delayed(const Duration(milliseconds: 200), () {
          var award = Awards(
              'coupon',
              count: exchangeNum,
              couponName: state.detailBean.value?.activity?.name ?? '',
              couponImg: state.detailBean.value?.theme?.ticketImg ?? '');
          showVcmRewardsDialog(award, state.detailBean.value?.themeActivityUser?.coupon ?? 0, endAction: (msg) {
            doHttpGetCurrentActivity();
            userCenter.loadPackageData();
            userCenter.modifyProperty(stones: ebb.stones);
            MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_STONE_STORE);
          });
        });
      }
    });
  }

  /// 启动免费制造倒计时
  void _startMidnightCountdown() async {
    // 获取或计算结束时间
    final endTimestamp = await _getCachedMidnightTimestamp();
    _updateMidnightCountdown(endTimestamp);

    _midnightCountdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateMidnightCountdown(endTimestamp);
    });
  }

  /// 获取缓存的倒计时时间戳
  Future<int> _getCachedMidnightTimestamp() async {
    // 从缓存获取结束时间戳
    final cachedTimestamp = MySPUtil.get(_midnightCacheKey);
    final now = DateTime.now();

    // 计算当天0点
    final midnight = DateTime(now.year, now.month, now.day + 1);
    final midnightTimestamp = midnight.millisecondsSinceEpoch;

    // 如果缓存有效则使用缓存
    if (cachedTimestamp != null && cachedTimestamp > now.millisecondsSinceEpoch) {
      return cachedTimestamp;
    }

    // 缓存无效时更新缓存
    MySPUtil.set(_midnightCacheKey, midnightTimestamp);
    return midnightTimestamp;
  }

  /// 更新免费制作倒计时
  void _updateMidnightCountdown(int endTimestamp) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final remainingMillis = endTimestamp - now;

    if (remainingMillis <= 0) {
      // 倒计时结束
      _resetCountdown();
    } else {
      state.midnightCountdownText.value = _formatCountdown(Duration(milliseconds: remainingMillis));
    }
  }

  /// 重置倒计时
  void _resetCountdown() {
    _midnightCountdownTimer?.cancel();
    _midnightCountdownTimer = null;
    MySPUtil.remove(_midnightCacheKey);
    state.detailBean.update((value){
      value?.themeActivityUser?.hasTaken = false;
    });
    state.midnightCountdownText.value = "";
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
      state.midnightCountdownText.value = '';
      doHttpGetCurrentActivity();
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

  /// 获取已集齐的 SR SSR数量
  int getCollectedCount() {
    if (state.detailBean.value == null || globalStoreData.mUserInfoState.mAllFurniture.value == null) {
      return 0;
    }

    var srIds = state.detailBean.value?.activity?.srFurnitureIds ?? [];
    var ssrIds = state.detailBean.value?.activity?.ssrFurnitureIds ?? [];

    // 获取本地家具缓存
    final userFurnitureIds = globalStoreData.mUserInfoState.mAllFurniture.map((e) => e.id).toList();

    int srCollected = 0;
    int ssrCollected = 0;

    // 计算SSR已收集数量
    srCollected = srIds.where((item) => userFurnitureIds.contains(item)).length;
    ssrCollected = ssrIds.where((item) => userFurnitureIds.contains(item)).length;

    return ssrCollected + srCollected;
  }
}
