import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:thinking_analytics/td_analytics.dart';
import '../app.dart';
import '../bean/regard_activitie_bean.dart';
import '../bean/sign_contract_result.dart';
import '../constant/ColorUtil.dart';
import '../event/home_refresh_event.dart';
import '../main.dart';
import '../message/message_manager.dart';
import '../net/api.dart';
import '../pay/pay_utils.dart';
import '../user/user_center.dart';
import '../utils/Analytics.dart';
import '../view/fish_store/logic.dart';
import 'gain_rewards_dialog.dart';
import 'mika_thoughts_buy_bottom.dart';

Future<dynamic> showMikaThoughtsDialog(List<RegardActivitieItem> regardActivitieList,int regardActivitieCountdown) {
  return showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      useSafeArea: false,
      useRootNavigator: true,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: PopScope(canPop: true, child: MikaThoughtsDialog(regardActivitieList: regardActivitieList, regardActivitieCountdown: regardActivitieCountdown)),
        );
      });
}

/// Mika心意弹窗
class MikaThoughtsDialog extends StatefulWidget {
  List<RegardActivitieItem> regardActivitieList;
  int regardActivitieCountdown;

  MikaThoughtsDialog({
    required this.regardActivitieList,
    required this.regardActivitieCountdown,
    Key? key,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _MikaThoughtsDialogState();
  }
}

class _MikaThoughtsDialogState extends State<MikaThoughtsDialog> with TickerProviderStateMixin{
  final UserManager userManager = Get.find<UserManager>();
  /// 添加新项插入动画控制
  final insertAnimationDuration = const Duration(milliseconds: 300);
  /// AnimatedList需要的GlobalKey
  final GlobalKey<AnimatedListState> animatedListKey =
      GlobalKey<AnimatedListState>();

  List<RegardActivitieItem> regardActivitieList = [];
  int regardActivitieCountdown = 0;

  /// 心意倒计时
  var countdownText = "";

  /// 倒计时定时器
  Timer? _countdownTimer;

  late PayUtils mPayUtil;

  var iosIndex = 0;
  var iosLength = 0;

  /// 过滤后的心意列表（只包含未领取的心意）
  List<RegardActivitieGood> _filteredGoodsList = [];

  /// 锁动画控制器
  List<AnimationController> animationControllers = [];

  @override
  void initState() {
    super.initState();
    regardActivitieList = widget.regardActivitieList;
    regardActivitieCountdown = widget.regardActivitieCountdown;

    ssReportSSEEvent("pay_activity_im",
        parameters: {"pay_activity_name": regardActivitieList[0].name});

    _filterGoodsList();

    _startCountdown();
    mPayUtil = PayUtils();
  }

  void _filterGoodsList() {
    final goods = regardActivitieList[0].goods ?? [];
    final goodids = regardActivitieList[0].goodIds ?? [];

    for (var controller in animationControllers) {
      controller.dispose();
    }
    animationControllers.clear();

    print('过滤前:');
    for (var item in goods) {
      print('商品ID: ${item.id}, name: ${item.name}');
    }

    setState(() {
      _filteredGoodsList = goods.where((goodsItem) {
        return !goodids.contains(goodsItem.id);
      }).toList();

      // 为每个项创建控制器，无论price是否为0
      for(var i = 0; i < _filteredGoodsList.length; i++){
        animationControllers.add(
            AnimationController(
              value: 0,
              vsync: this,
              duration: const Duration(seconds: 1),
            )
        );
      }
    });

    print('过滤后:');
    for (var item in _filteredGoodsList) {
      print('商品ID: ${item.id}, name: ${item.name}');
    }
  }

  @override
  void dispose() {
    for (var element in animationControllers) {
      element.dispose();
    }
    _countdownTimer?.cancel();
    mPayUtil.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [_buildThoughtsList(), _buildTop(), _buildBottom()],
    );
  }

  /// 列表布局
  _buildThoughtsList() {
    return Container(
        margin: EdgeInsets.only(top: 178.w, left: 40.w, right: 40.w),
        child: MediaQuery.removePadding(
          context: context,
          removeTop: true,
          child: AnimatedList(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            key: animatedListKey,
            initialItemCount: _filteredGoodsList.length,
            itemBuilder: (context, index, animation) {
              return _buildItem(index);
            },
          ),
        ));
  }

  /// Item
  _buildItem(int index) {

    var goodItem = _filteredGoodsList[index];

    List<Awards> goodItems = [];
    if(goodItem.stone! > 0){
      goodItems.add(Awards('钻石',count: goodItem.stone!, couponImg: 'assets/images/fish_store_img1.webp'));
    }
    if(goodItem.fish! > 0){
      goodItems.add(Awards('小鱼干',count: goodItem.fish!, couponImg: 'assets/images/fish_store_img2.webp'));
    }
    if(goodItem.adCoupon! > 0){
      goodItems.add(Awards('免广告券',count: goodItem.adCoupon!, couponImg: 'assets/images/fish_store_img5.webp'));
    }

    return Container(
      width: double.infinity,
      height: 118.w,
      margin: EdgeInsets.only(top: 12.w),
      decoration: const BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage(
                  "assets/images/mika_thoughts_dialog_item_bg.webp"))),
      child: Column(
        children: [
          goodItems.length == 1
              ? Stack(
            children: [
              Container(
                width: 157.w,
                height: 38.w,
                margin: EdgeInsets.only(top: 20.w, left: 10.w),
                padding: EdgeInsets.only(left: 38.w),
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.fill,
                        image: AssetImage(
                            "assets/images/mika_thoughts_dialog_item_img1.webp"))),
                child: Text(
                  '${goodItems[0].type}×${goodItems[0].count}',
                  style: TextStyle(
                      fontSize: 14.sp,
                      color: ColorUtil.color_7C565B,
                      fontWeight: FontWeight.w600),
                ),
              ),
              Container(
                width: 66.w,
                height: 64.w,
                margin: EdgeInsets.only(top: 8.w),
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.fill,
                        image: AssetImage(
                            "assets/images/mika_thoughts_dialog_item_img2.webp"))),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      '${goodItems[0].couponImg}',
                      width: 24.w,
                      height: 24.w,
                      fit: BoxFit.fill,
                    )
                  ],
                ),
              )
            ],
          )
              : Container(
            margin: EdgeInsets.only(left: 4.w, right: 16.w, top: 6.w),
            width: double.infinity,
            height: 60.w,
            alignment: Alignment.topCenter,
            child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: goodItems.length,
                    itemBuilder: (context, listIndex) {
                      return Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          Container(
                            width: 79.w,
                            height: 25.w,
                            margin: EdgeInsets.only(top: 36.w, left: 12.w),
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                                image: DecorationImage(
                                    fit: BoxFit.fill,
                                    image: AssetImage(
                                        "assets/images/mika_thoughts_dialog_item_img3.webp"))),
                            child: Text(
                              '${goodItems[listIndex].type}×${goodItems[listIndex].count}',
                              style: TextStyle(
                                  fontSize: 10.sp,
                                  color: ColorUtil.color_7C565B,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                          Container(
                            width: 41.w,
                            height: 41.w,
                            decoration: const BoxDecoration(
                                image: DecorationImage(
                                    fit: BoxFit.fill,
                                    image: AssetImage(
                                        "assets/images/mika_thoughts_dialog_item_img4.webp"))),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  '${goodItems[listIndex].couponImg}',
                                  width: 18.w,
                                  height: 18.w,
                                  fit: BoxFit.fill,
                                )
                              ],
                            ),
                          )
                        ],
                      );
                    })),
          ),
          GestureDetector(
            onTap: () {
              // 只有第一个可点击
              if (index != 0) return;

              double price = _filteredGoodsList[index].price ?? 0;
              if(price > 0){
                animationControllers[index].forward();
                Future.delayed(const Duration(milliseconds: 600), () {
                  setState(() {
                    iosIndex = index;
                    iosLength = goodItems.length;
                  });
                  pay(index, goodItems.length);
                });
              }else{
                freeGet(index, goodItems.length);
              }
            }.myThrottle(milliseconds: 3000),
            child: Container(
              width: 95.w,
              height: 35.w,
              padding: EdgeInsets.only(bottom: 4.w),
              margin: EdgeInsets.only(top: goodItems.length == 1 ? 2.w : 8.w),
              decoration: BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.fill,
                      image: AssetImage(index == 0
                              ? "assets/images/mika_thoughts_dialog_item_btn_y.webp"
                              : "assets/images/mika_thoughts_dialog_item_btn_n.webp"
                      )
                  )
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _filteredGoodsList[index].price != 0 ? LottieBuilder.asset(
                    "assets/lottie/thoughts_lock/data.json",
                    repeat: true,
                    animate: false,
                    width: 22.w,
                    height: 22.w,
                    controller: animationControllers[index],
                  ) : const SizedBox(),
                  SizedBox(
                    width: 4.w,
                  ),
                  Text(
                    _filteredGoodsList[index].price == 0 ? '领取' : '¥${_filteredGoodsList[index].price}',
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorUtil.color_7C565B,
                        fontWeight: FontWeight.w700),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 顶部布局
  _buildTop() {
    return Stack(
      children: [
        Image.asset(
          'assets/images/mika_thoughts_dialog_top_img.webp',
          width: 375.w,
          height: 206.w,
          fit: BoxFit.fill,
        ),
        Container(
            width: 375.w,
            alignment: Alignment.topCenter,
            margin: EdgeInsets.only(top: 56.w, right: 16.w),
            child: Text('$countdownText',
                style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w700))),
        Positioned(
          right: 0,
          top: 100.w,
          child: GestureDetector(
            child: Container(
              color: Colors.transparent,
              padding: EdgeInsets.only(
                  right: 50.w, top: 12.w, left: 20.w, bottom: 20.w),
              child: Image.asset(
                'assets/images/mika_thoughts_dialog_close.webp',
                width: 24.w,
                height: 24.w,
                fit: BoxFit.fill,
              ),
            ),
            onTap: () {
              Get.back();
            },
          ),
        )
      ],
    );
  }

  /// 底部布局
  _buildBottom() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Image.asset(
        'assets/images/mika_thoughts_dialog_btm_img.webp',
        width: 380.w,
        height: 158.w,
        fit: BoxFit.fill,
      ),
    );
  }

  /// 删除互动心意Item动画
  void removeInteractionMessage(int index, int length) {
    animatedListKey.currentState?.removeItem(
      index,
      (context, animation) => _buildRemovedItem(index, length, animation),
      duration: const Duration(milliseconds: 300),
    );

    Future.delayed(const Duration(milliseconds: 500), () {
      _filterGoodsList();
      if (_filteredGoodsList.isEmpty) {
        Future.delayed(Duration.zero, () {
          if (mounted) Get.back();
        });
      }
    });
  }

  /// 构建被删除项的动画布局
  Widget _buildRemovedItem(int index, int length, Animation<double> animation) {
    return SizeTransition(sizeFactor: animation, child: _buildItem(index));
  }

  /// 支付
  pay(int index, int length) async {
    if (Platform.isAndroid)  {
      print('${_filteredGoodsList[0]}');
      showMikaThoughtsBuyBottom(_filteredGoodsList[index]).then((success){
        if (success != null && success) {

          final item = _filteredGoodsList[index];

          // 创建奖励列表（按stone->fish->coupon顺序）
          final rewards = [
            if (item.stone != null && item.stone! > 0)
              Awards('stone', count: item.stone!),
            if (item.fish != null && item.fish! > 0)
              Awards('fish', count: item.fish!),
            if (item.adCoupon != null && item.adCoupon! > 0)
              Awards('adCoupon', count: item.adCoupon!),
          ];

          _showRewardsSequentially(rewards, 0, index, length);
        }else{
          animationControllers[index].reset();
        }
      });
    } else {
      try {
        var id = _filteredGoodsList[index].id ?? 0;
        final superProperty = await TDAnalytics.getPresetProperties();
        final report = {
          "coinspage_source": "首页付费活动",
          "current_coins": "${globalStoreData.mProperty.value?.stones ?? 0}",
          "coins_type": "付费活动",
          "coins_name": "付费活动${_filteredGoodsList[index].price}",
          "coins_price": "${_filteredGoodsList[index].price}元",
          "coins_num": _filteredGoodsList[index].stone,
          "coins_pay_type" : "apple",
        };
        final result = await Api.post((client) => client.createRegardOrder('APPLE',id, jsonEncode(report), jsonEncode(superProperty)), isShowDialog: true);
        if (result == null) {
          MyToastUtil.showFormalToast("支付失败");
          animationControllers[index].reset();
          return;
        }
        ssReportSSEEvent("coins_order_click",
            parameters: {
              "coinspage_source": "首页付费活动",
              "current_coins": "${globalStoreData.mProperty.value?.stones ?? 0}",
              "coins_type": "付费活动",
              "coins_name": "付费活动${_filteredGoodsList[index].price}",
              "coins_price": "${_filteredGoodsList[index].price}元",
              "coins_num": _filteredGoodsList[index].stone,
              "coins_pay_type" : "apple",
              "order_id" : result.orderId
            });
        showPublicNetWorkProgressDialog();
        mPayUtil.payApple(_filteredGoodsList[index].productId!, result.orderId, _payResult);
      } catch (e) {
        MyToastUtil.showFormalToast("支付失败");
        animationControllers[index].reset();
      }
    }
  }

  /// 支付结果
  _payResult(code, msg) {
    closePublicNetWorkProgressDialog();
    if (code == 0) {

      final item = _filteredGoodsList[iosIndex];

      // 创建奖励列表（按stone->fish->coupon顺序）
      final rewards = [
        if (item.stone != null && item.stone! > 0)
          Awards('stone', count: item.stone!),
        if (item.fish != null && item.fish! > 0)
          Awards('fish', count: item.fish!),
        if (item.adCoupon != null && item.adCoupon! > 0)
          Awards('adCoupon', count: item.adCoupon!),
      ];

      _showRewardsSequentially(rewards, 0, iosIndex, iosLength);
      MyToastUtil.showFormalToast("支付成功");
    } else {
      print("支付失败：${code}---${msg}");
      animationControllers[iosIndex].reset();
      MyToastUtil.showFormalToast("支付失败");
    }
  }

  /// 免费领取
  void freeGet(int index, int length){
    var id = _filteredGoodsList[index].id ?? 0;
    Api.post((client) {
      return client.takeRegardActivityAward(id);
    }).then((result) async {
      final item = _filteredGoodsList[index];

      // 创建奖励列表（按stone->fish->coupon顺序）
      final rewards = [
        if (item.stone != null && item.stone! > 0)
          Awards('stone', count: item.stone!),
        if (item.fish != null && item.fish! > 0)
          Awards('fish', count: item.fish!),
        if (item.adCoupon != null && item.adCoupon! > 0)
          Awards('adCoupon', count: item.adCoupon!),
      ];

      _showRewardsSequentially(rewards, 0, index, length);
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 显示奖励弹窗
  void _showRewardsSequentially(List<Awards> rewards, int currentIndex, int itemIndex, int length) {

    // 所有奖励显示完毕，更新UI
    if (currentIndex >= rewards.length) {
      // 添加已领取的ID
      setState(() {
        var id = _filteredGoodsList[itemIndex].id ?? 0;
        regardActivitieList[0].goodIds!.add(id);
      });

      userManager.loadFishCount();
      userManager.modifyProperty();
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_STONE_STORE);

      removeInteractionMessage(itemIndex,length);
      return;
    }

    showGainRewardsDialog(rewards[currentIndex], endAction: (msg) {
      _showRewardsSequentially(rewards, currentIndex + 1, itemIndex, length);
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
    final now = DateTime.now();
    final endTime = DateTime.fromMillisecondsSinceEpoch(regardActivitieCountdown);

    // 计算剩余时间
    final difference = endTime.difference(now);

    // 格式化倒计时文本
    setState(() {
      countdownText = _formatCountdown(difference);
    });

    if (difference.isNegative || difference.inSeconds == 0) {
      // 活动结束，刷新数据
      _countdownTimer?.cancel();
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
