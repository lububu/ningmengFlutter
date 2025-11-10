import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/dialog/home_matched_history_list_dialog.dart';
import 'package:mika/dialog/home_matched_restory_pay_dialog.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/view/utils/global_utils.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../app.dart';
import '../bean/other_info.dart';
import '../bean/user_bean.dart';
import '../constant/ColorUtil.dart';
import '../core/utils/my_sp_util.dart';
import '../core/utils/my_toast_util.dart';
import '../main.dart';
import '../net/api.dart';
import '../route/Routes.dart';
import '../user/user_center.dart';
import '../utils/Analytics.dart';
import '../view/main/main/logic.dart';

/// 二次匹配中弹窗
class HomeMatchedAgainDialog extends StatefulWidget {
  OtherInfo otherInfo;

  final userCenter = Get.find<UserManager>();

  HomeMatchedAgainDialog({required this.otherInfo, Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _HomeMatchedAgainDialog(otherInfo: otherInfo);
  }
}

class _HomeMatchedAgainDialog extends State<HomeMatchedAgainDialog> {
  _HomeMatchedAgainDialog({required this.otherInfo});

  OtherInfo otherInfo;

  final userCenter = Get.find<UserManager>();
  late StreamSubscription<UserBean?> listener;

  @override
  void initState() {
    super.initState();
    listener = userCenter.rxUser.listen(_onUserChange);
    ssReportSSEEvent("home0_mate_page_im", parameters: {"type": "二次匹配弹窗"});
  }

  @override
  void dispose() {
    listener.cancel();
    super.dispose();
  }

  _onUserChange(UserBean? user) {
    if (user?.other_user != null) {
      // Get.back();
    }
  }

  var inRequest = false;

  _bindMika() {
    if (fastClick()) {
      return;
    }
    print("绑定");
    if (inRequest) {
      return;
    }
    ssReportSSEEvent("home0_mate_page2_ck", parameters: {"choose": "重新开始"});
    inRequest = true;
    App.engine
        ?.clearMessages(RCIMIWConversationType.private, otherInfo.code ?? '',
            null, 0, RCIMIWMessageOperationPolicy.localRemote)
        .then((_) {});

    MySPUtil.remove("groupId");
    MySPUtil.remove("questionsList");
    MySPUtil.remove("originalQuestionsList");

    MySPUtil.remove("guessGameBean");
    MySPUtil.remove("turnGameBean");
    MySPUtil.remove("turnGameQuestion");
    MySPUtil.remove("memeGameBean");
    MySPUtil.remove("networkImagesChallengeGameBean");
    MySPUtil.remove("brainGameBean");

    MySPUtil.remove("myFestivals");
    globalStoreData.festival.value = '';

    MySPUtil.remove("lottery_cool_down_end");
    MySPUtil.remove("midnight_end_timestamp");

    Api.post((client) {
      return client.bindMika(otherInfo.code ?? '');
    }).then((v) async {
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_BIND_SUCCESS,
          targetCode: otherInfo.code ?? '');
      userCenter.syncAllData(updateUserInfo: true);

      // ssReportSSEEvent("mate_suc");
      MyToastUtil.showFormalToast("绑定成功啦");
      await Future.delayed(const Duration(milliseconds: 500));
      Get.offNamed(Routes.homeMatch);
      await Future.delayed(const Duration(milliseconds: 200));
      try {
        await userCenter.syncAllData(updateUserInfo: true);
        MessageManager.syncStatusMessage(
          MessageManager.MESSAGE_ONLINE_FRESH,
        );
      } catch (e) {
        print(e);
      }
      inRequest = false;
    }).catchError((e) {
      inRequest = false;
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  _reBindMika() async {
    if (fastClick()) {
      return;
    }
    Histories? histories;
    if (otherInfo.histories!.length > 1) {
      histories = await showHomeMatchedHistoryListDialog(otherInfo.histories!);
    } else {
      histories = otherInfo.histories!.first;
    }
    if (histories == null) {
      return;
    }
    final paySuccess = await showHomeMatchedRestorePayDialog(histories!);
    if (!paySuccess) {
      return;
    }
    print("恢复绑定");

    ssReportSSEEvent("home0_mate_page2_ck", parameters: {"choose": "恢复数据"});
    MessageManager.syncStatusMessage(MessageManager.MESSAGE_RECOVER_SUCCESS,
        targetCode: otherInfo.code ?? '');
    await userCenter.syncAllData(updateUserInfo: true);
    MyToastUtil.showFormalToast("恢复成功啦");
    Future.delayed(const Duration(milliseconds: 500), () {
      Get.back();
      MessageManager.syncStatusMessage(
        MessageManager.MESSAGE_ONLINE_FRESH,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 264.h,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image:
                  AssetImage('assets/images/home_matched_again_dialog_bg.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              GestureDetector(
                child: Container(
                  color: Colors.transparent,
                  padding: const EdgeInsets.all(4),
                  margin: const EdgeInsets.only(top: 50, right: 40),
                  child: Image.asset(
                    'assets/images/login_dialog_one_close.webp',
                    width: 30.w,
                    height: 30.w,
                    fit: BoxFit.fill,
                  ),
                ),
                onTap: () {
                  Get.back();
                },
              ),
              Column(
                children: [
                  Container(),
                  Text(
                    '你和ta似乎有一段回忆',
                    style: TextStyle(
                      fontSize: 20.sp,
                      color: ColorUtil.color_845D5B,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 50.w,
                        height: 12.h,
                        margin: const EdgeInsets.only(top: 12),
                        decoration: BoxDecoration(
                          color: ColorUtil.color_FEDC9A,
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      Text(
                        '是否要找回那段美好的记忆?',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: ColorUtil.color_845D5B,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  )
                ],
              )
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 26),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                child: Container(
                  width: 300.w,
                  height: 56.h,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/jc_not.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '重新开始',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: ColorUtil.color_7C565B,
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
                onTap: () {
                  _bindMika();
                },
              ),
              SizedBox(
                height: 18.h,
              ),
              GestureDetector(
                child: Container(
                  width: 300.w,
                  height: 56.h,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/jc_yes.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '恢复数据',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: ColorUtil.color_7C565B,
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
                onTap: () {
                  _reBindMika();
                },
              )
            ],
          ),
        )
      ],
    );
  }
}
