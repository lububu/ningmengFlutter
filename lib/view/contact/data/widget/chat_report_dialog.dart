import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/app.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/main.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/net/api.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/contact/data/widget/chat_open_destroy_when_read.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../contact_logic.dart';

//聊天页面举报弹窗
class ChatReportDialog extends Dialog {
  const ChatReportDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return ReportWidget();
  }
}

class ReportWidget extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return ReportState();
  }
}

class ReportState extends State<ReportWidget> {
  var isReport = false;
  UserManager userManager = Get.find<UserManager>();

  final ContactLogic contactLogic = Get.put(ContactLogic());
  late String otherCode;
  late int autoDestroyTime;
  StreamSubscription<UserBean?>? _subscription;

  @override
  void initState() {
    super.initState();
    isReport = MySPUtil.get<bool>("is_reported") ?? false;
    otherCode = userManager.user?.other_user?.code ?? "";
    _subscription = userManager.rxUser.listen((user) {
      print("自动清理");
      setState(() {
        autoDestroyTime = userManager.user?.mika?.auto_destroy_time ?? 0;
      });
    });
    autoDestroyTime = userManager.user?.mika?.auto_destroy_time ?? 0;
  }

  @override
  dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  _clearMessage() {
    showPublicDeteleDialog(context, "要清空多久的记录呢？", "全部清空", "清空最近一天", () {
      contactLogic.deleteMessage(true, (bool success) {
        MyToastUtil.showFormalToast(success ? "清空成功辣" : "清除失败啦");
        Get.back();
      });
    }, () {
      contactLogic.deleteMessage(false, (bool success) {
        MyToastUtil.showFormalToast(success ? "清空成功辣" : "清除失败啦");
        Get.back();
      });
    });
  }

  _exchangeAutoDestroyTime() {
    Get.dialog(
            DestroyWhenReadOpenConfirm(
              isOpen: autoDestroyTime != 0,
            ),
            barrierDismissible: true,
            barrierColor: ColorUtil.color_dialog_bg)
        .then((result) {
      if (result == true) {
        Api.post((client) => (autoDestroyTime == 0)
            ? client.startAutoDestroy()
            : client.endAutoDestroy()).then((result) {
          final data = result?.autoDestroyTime ?? 0;
          userManager.modifyUserInfo(autoDestroyTime: data);
          MessageManager.syncStatusMessage(
              MessageManager.MESSAGE_USER_INFO_CHANGE);
          setState(() {
            autoDestroyTime = data;
          });
        }).catchError((e) {
          MyToastUtil.showFormalToast("操作失败拉，稍后再试试呢");
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.bottomCenter,
      padding: EdgeInsets.only(bottom: 30.w),
      child: Column(
        spacing: 14.w,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () => {_exchangeAutoDestroyTime()},
            child: SizedBox(
              width: 301.w,
              height: 80.w,
              child: Stack(
                children: [
                  Positioned(
                    top: 10.w,
                    child: Container(
                      height: 70.w,
                      width: 301.w,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              fit: BoxFit.fill,
                              image: AssetImage(assetPath((autoDestroyTime == 0)
                                  ? "contact_action_button_white.webp"
                                  : "contact_action_button_yellow.webp")))),
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 20.w,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          if (autoDestroyTime != 0)
                            Image.asset(
                              width: 25.w,
                              height: 25.w,
                              assetPath("contact_destroy_when_read_icon2.webp"),
                              fit: BoxFit.fill,
                            ),
                          Text(
                            (autoDestroyTime == 0) ? "自动清理" : "自动清理开启中",
                            style: const TextStyle(
                                fontSize: 16,
                                color: ColorUtil.color_7C565B,
                                fontFamily: FontFamily.jcytFont,
                                fontWeight: FontWeight.w700),
                          ),
                          if (autoDestroyTime != 0)
                            Image.asset(
                              width: 25.w,
                              height: 25.w,
                              assetPath("contact_destroy_when_read_icon2.webp"),
                              fit: BoxFit.fill,
                            )
                        ],
                      ),
                    ),
                  ),
                  if (autoDestroyTime != 0)
                    Positioned(
                      top: 0,
                      left: 26.w,
                      child: Image.asset(
                        width: 40.w,
                        height: 27.w,
                        assetPath("contact_destroy_when_read_icon1.webp"),
                        fit: BoxFit.fill,
                      ),
                    ),
                  if (autoDestroyTime != 0)
                    Positioned(
                      top: 0,
                      right: 26.w,
                      child: Image.asset(
                        width: 40.w,
                        height: 27.w,
                        assetPath("contact_destroy_when_read_icon1.webp"),
                        fit: BoxFit.fill,
                      ),
                    )
                ],
              ),
            ),
          ),
          _buildButton("清空记录", () {
            _clearMessage();
          }),
          _buildButton(isReport ? "取消举报" : "举报", () {
            _report();
          }),
          Obx(() =>
              _buildButton(userManager.blackOther.value ? "取消拉黑" : "拉黑", () {
                _modifyBlack();
              })),
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              margin: EdgeInsets.only(top: 6.w),
              padding: EdgeInsets.all(10.w),
              child: Image.asset(
                width: 35.w,
                height: 35.w,
                assetPath("login_dialog_one_close.webp"),
                fit: BoxFit.fill,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildButton(String word, Function() click) {
    return GestureDetector(
      onTap: () => click.call(),
      child: Container(
        height: 70.w,
        width: 301.w,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(
                    "assets/images/contact_action_button_white.webp"))),
        child: Text(
          word,
          style: const TextStyle(
              fontSize: 16,
              color: ColorUtil.color_7C565B,
              fontFamily: FontFamily.jcytFont,
              fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  _report() {
    print("举报");
    setState(() {
      isReport = !isReport;
    });
    MySPUtil.set("is_reported", isReport);
    if (isReport) {
      MyToastUtil.showFormalToast("举报成功!");
    }
  }

  _modifyBlack() {
    print("拉黑");
    if (userManager.blackOther.value) {
      App.engine?.removeFromBlacklist(otherCode, callback:
          IRCIMIWRemoveFromBlacklistCallback(
              onBlacklistRemoved: (int? code, String? userId) {
        if (code == 0) {
          userManager.blackOther.value = false;
          MyToastUtil.showFormalToast("取消成功！");
        } else {
          MyToastUtil.showFormalToast("解除拉黑失败!");
        }
      }));
    } else {
      App.engine?.addToBlacklist(otherCode, callback:
          IRCIMIWAddToBlacklistCallback(
              onBlacklistAdded: (int? code, String? userId) {
        if (code == 0) {
          userManager.blackOther.value = true;
          MyToastUtil.showFormalToast("拉黑成功！");
        } else {
          MyToastUtil.showFormalToast("拉黑失败!");
        }
      }));
    }
  }
}
