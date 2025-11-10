import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/other_info.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/share_util.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/utils/global_utils.dart';
import 'package:vibration/vibration.dart';

import '../constant/ColorUtil.dart';
import '../utils/Analytics.dart';
import 'home_matched_progress_dialog.dart';

/// 匹配邀请弹窗
class HomeMatchedBottom extends StatefulWidget {
  const HomeMatchedBottom({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeMatchedBottom();
  }
}

class _HomeMatchedBottom extends State<HomeMatchedBottom> {
  TextEditingController controller = TextEditingController();
  FocusNode focusNode = FocusNode();
  var myCode = "";
  late StreamSubscription<UserBean?> listener;
  var showKeyBoard = false;
  var safeHeight = 0.0;
  var hasVibration = false;
  var enAbleSend = false;
  final center = Get.find<UserManager>();

  @override
  void initState() {
    super.initState();
    ssReportSSEEvent("home0_mate_page_im", parameters: {"type": "匹配弹窗"});
    myCode = center.user?.code ?? "";
    listener = center.rxUser.listen(_onUserChange);
    safeHeight = MediaQuery.of(Get.context!).padding.bottom;

// 当输入框获得焦点时显示自定义键盘
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        ssReportSSEEvent("home0_mate_page_ck", parameters: {"name": "输入邀请码"});
        setState(() {
          showKeyBoard = true;
        });
      }
    });
    Vibration.hasVibrator().then((h) {
      hasVibration = h;
    });
  }

  @override
  void dispose() {
    listener.cancel();
    focusNode.dispose();
    super.dispose();
  }

  _onUserChange(UserBean? user) {
    if (user?.other_user != null) {
      Get.back();
    }
  }

  /// 获取code对应的用戶信息
  _checkOtherCode() {
    final text = controller.text;
    if (text.isEmpty) {
      setState(() {
        enAbleSend = false;
      });
      return;
    }
    Api.post((client) {
      return client.loadOther(text);
    }).then((v) {
      if (v != null) {
        Get.back();
        _showBindDialog(v);
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
      controller.text = "";
      setState(() {
        showKeyBoard = false;
        enAbleSend = false;
        focusNode.unfocus();
      });
    });
  }

  _showBindDialog(OtherInfo info) {
    showDialog(
        context: context,
        barrierColor: ColorUtil.color_70A0A0A0,
        barrierDismissible: true,
        routeSettings: const RouteSettings(name: "match_again"),
        builder: (_) {
          return PopScope(
              canPop: true, child: HomeMatchedProgressDialog(otherInfo: info));
        });
  }

  _shareUrl(int type) {
    if (fastClick()) {
      return;
    }

    ssReportSSEEvent("home0_mate_page_ck",
        parameters: {"name": (type == 0) ? "微信" : "QQ"});
    final url =
        "https://www.meizhuangji.cn/share/launch.html?nickname=${center.user?.name ?? ""}&head="
        "}&code=${center.user?.code ?? ""}";
    if (type == 0) {
      ///微信
      ShareUtil.ShareUrlToWx(url);
    } else if (type == 1) {
      ///q
      ShareUtil.ShareUrlToQQ(url);
    }
  }

  _handleKeyboard(String key) {
    if (key == "取消") {
      if (controller.text.isNotEmpty) {
        controller.text =
            controller.text.substring(0, controller.text.length - 1);
      }
    } else if (key == "确认") {
      _checkOtherCode();
    } else {
      final text = controller.text + key;
      if (text.length > 10) {
        MyToastUtil.showFormalToast("不能超过10字哟");
        controller.text = text.substring(0, 10);
      } else {
        controller.text = text;
      }
    }
    setState(() {
      enAbleSend = controller.text.isNotEmpty;
      print(
          "可点击:${enAbleSend}  ${controller.text.isNotEmpty}  ${controller.text.length}");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
            right: 25,
            top: 13,
            child: GestureDetector(
              onTap: () => {Get.back()},
              child: Image.asset(assetPath("idb_img2.png")),
            )),
        Container(
          margin: EdgeInsets.only(top: 40.w),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(assetPath("dialog_bottom_bg.png")),
              centerSlice: const Rect.fromLTRB(50, 50, 200, 200),
              fit: BoxFit.fill,
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 56.w,
                ),
                GestureDetector(
                  behavior: HitTestBehavior.opaque, //
                  onTap: () {
                    if (showKeyBoard) {
                      setState(() {
                        focusNode.unfocus();
                        showKeyBoard = false;
                      });
                    }
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        '快去邀请Ta一起贴贴吧~',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            fontFamily: FontFamily.jcytFont,
                            color: ColorUtil.color_7C565B),
                      ),
                      SizedBox(
                        height: 9.w,
                      ),
                      const Text(
                        '匹配后解锁神秘惊喜哦～',
                        style: TextStyle(
                            fontSize: 13, color: ColorUtil.color_7C565B),
                      ),
                      SizedBox(
                        height: 7.w,
                      ),
                      Image.asset(
                          width: 189.w,
                          height: 131.w,
                          fit: BoxFit.fill,
                          assetPath("dialog_invite_icon.webp")),
                      SizedBox(
                        height: 7.w,
                      ),
                      Text(
                        '我的邀请码:',
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            fontFamily: FontFamily.jcytFont,
                            color: ColorUtil.color_7C565B),
                      ),
                      const SizedBox(
                        height: 9,
                      ),
                      GestureDetector(
                        onTap: () {
                          ssReportSSEEvent("home0_mate_page_ck",
                              parameters: {"name": "复制"});
                          Clipboard.setData(ClipboardData(text: myCode));
                          MyToastUtil.showFormalToast('邀请码复制成功，快去邀请ta~');
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const SizedBox(
                              width: 34,
                            ),
                            IntrinsicWidth(
                              child: Stack(
                                alignment: Alignment.bottomCenter,
                                children: [
                                  Text(
                                    myCode,
                                    style: TextStyle(
                                        fontSize: 24.sp,
                                        height: 1,
                                        fontFamily: FontFamily.jcytFont,
                                        fontWeight: FontWeight.w700,
                                        color: ColorUtil.color_7C565B),
                                  ),
                                  Container(
                                    margin:
                                    const EdgeInsets.only(bottom: 0),
                                    height: 2,
                                    color: ColorUtil.color_7C565B,
                                  )
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.only(left: 10),
                              child: Image.asset(
                                'assets/images/home_copy.png',
                                fit: BoxFit.fill,
                                width: 24,
                                height: 24,
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 17.h,
                      ),
                      Text(
                        'Ta的邀请码:',
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            fontFamily: FontFamily.jcytFont,
                            color: ColorUtil.color_7C565B),
                      ),
                      SizedBox(
                        height: 7.h,
                      ),
                      Container(
                        width: 312,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Image.asset(
                              assetPath("invite_input_bg.png"),
                              width: 312,
                              height: 58,
                              fit: BoxFit.fill,
                            ),
                            Container(
                              color: Colors.transparent,
                              alignment: Alignment.center,
                              child: TextField(
                                focusNode: focusNode,
                                controller: controller,
                                // readOnly: true,
                                keyboardType: TextInputType.none,
                                cursorColor: Colors.white,
                                style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700),
                                decoration: const InputDecoration(
                                  hintText: "点击输入对方的邀请码",
                                  hintStyle: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700),
                                  border: InputBorder.none,
                                ),
                                textAlign: TextAlign.center,
                                inputFormatters: <TextInputFormatter>[
                                  LengthLimitingTextInputFormatter(10),
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'[0-9]')), // 只允许输入数字
                                ],
                                onChanged: (value) {},
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 29.w,
                        children: [
                          GestureDetector(
                            onTap: () {
                              _shareUrl(0);
                            },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  fit: BoxFit.fill,
                                  assetPath("invate_share_wx.webp"),
                                  width: 64.w,
                                  height: 64.w,
                                ),
                                Text(
                                  "微信邀请",
                                  style: TextStyle(
                                      color: ColorUtil.color_7C565B,
                                      fontSize: 10.sp),
                                )
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              _shareUrl(1);
                            },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  fit: BoxFit.fill,
                                  assetPath("invate_share_qq.webp"),
                                  width: 64.w,
                                  height: 64.w,
                                ),
                                Text(
                                  "QQ邀请",
                                  style: TextStyle(
                                      color: ColorUtil.color_7C565B,
                                      fontSize: 10.sp),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 13.h,
                      ),
                    ],
                  ),
                ),
                if (showKeyBoard) _buildKeyBoard(),
                SizedBox(
                  height: 10.h + safeHeight,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildKeyBoard() {
    return Container(
      padding: EdgeInsets.only(left: 15.w, right: 15.w),
      child: Column(
        spacing: 7.w,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildLine1(),
          _buildLine2(),
          _buildLine3(),
          _buildLine4(),
        ],
      ),
    );
  }

  Widget _buildLine1() {
    return Row(
      mainAxisSize: MainAxisSize.max,
      spacing: 8.w,
      children: [
        _buildKey("1"),
        _buildKey("2"),
        _buildKey("3"),
      ],
    );
  }

  Widget _buildLine2() {
    return Row(
      spacing: 8.w,
      children: [
        _buildKey("4"),
        _buildKey("5"),
        _buildKey("6"),
      ],
    );
  }

  Widget _buildLine3() {
    return Row(
      spacing: 8.w,
      children: [
        _buildKey("7"),
        _buildKey("8"),
        _buildKey("9"),
      ],
    );
  }

  Widget _buildLine4() {
    return Row(
      mainAxisSize: MainAxisSize.max,
      spacing: 8.w,
      children: [_buildKey("取消", style: 1), _buildKey("0"), _buildConfirmKey()],
    );
  }

  var downKey = "";

  Widget _buildKey(String text, {int style = 0}) {
    return Expanded(
        child: GestureDetector(
      onTap: () {
        _handleKeyboard(text);
        if (hasVibration) {
          Vibration.vibrate(duration: 30, amplitude: 255);
        }
      },
      onPanCancel: () {
        setState(() {
          downKey = "";
        });
      },
      onPanDown: (_) {
        setState(() {
          downKey = text;
        });
      },
      child: Opacity(
        opacity: (text == "确认")
            ? (enAbleSend ? (downKey == text ? 0.5 : 1.0) : 0.5)
            : (downKey == text ? 0.5 : 1.0),
        child: Container(
          alignment: Alignment.center,
          height: 39.w,
          decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(20)),
              color: (style == 0)
                  ? const Color(0xfffcf1d8)
                  : const Color(0xfffffaef),
              boxShadow: const [
                BoxShadow(
                    color: Color(0xffebdec0),
                    offset: Offset(0.0, 2), //阴影xy轴偏移量
                    spreadRadius: 0 //阴影扩散程度
                    )
              ]),
          child: (text == "取消")
              ? Image.asset(
                  fit: BoxFit.fill,
                  assetPath("keyboard_delete_icon.webp"),
                  width: 25.w,
                  height: 25.w,
                )
              : Text(
                  text,
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontFamily: FontFamily.jcytFont,
                      color: ColorUtil.color_7C565B,
                      fontWeight: FontWeight.w500),
                ),
        ),
      ),
    ));
  }

  Widget _buildConfirmKey() {
    return Expanded(
        child: GestureDetector(
      onTap: () {
        _handleKeyboard("确认");
        if (hasVibration) {
          Vibration.vibrate(duration: 30, amplitude: 255);
        }
      },
      onPanCancel: () {
        setState(() {
          downKey = "";
        });
      },
      onPanDown: (_) {
        setState(() {
          downKey = "确认";
        });
      },
      child: Opacity(
        opacity: (enAbleSend ? (downKey == "确认" ? 0.5 : 1.0) : 0.5),
        child: Container(
          padding: EdgeInsets.only(bottom: 4.w),
          alignment: Alignment.center,
          height: 39.w,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(assetPath("match_key_confirm_bg.webp")),
              fit: BoxFit.fill,
            ),
          ),
          child: Text(
            "确认",
            style: TextStyle(
                fontSize: 17.sp,
                fontFamily: FontFamily.jcytFont,
                color: ColorUtil.color_7C565B,
                fontWeight: FontWeight.w500),
          ),
        ),
      ),
    ));
  }
}
