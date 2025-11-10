import 'dart:io';

import 'package:appinfo/appinfo.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/view/main/main/logic.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:tencent_kit/tencent_kit.dart';
import 'package:wechat_kit/wechat_kit.dart';
import 'package:wechat_kit_extension/wechat_kit_extension.dart';

import '../../constant/ColorUtil.dart';
import '../../constant/login.dart';
import '../../core/utils/app_utils.dart';
import '../../core/utils/tencent/model/tencent_api_resp.dart';
import '../../core/utils/tencent/tencent_api.dart';
import '../../dialog/login_privacy_dialog.dart';
import '../../dialog/public_dialog.dart';
import '../../route/Routes.dart';
import 'login_state.dart';

class LoginLogic extends GetxController {
  final LoginState state = LoginState();
  final userCenter = Get.find<UserManager>();
  final methodChannel = const MethodChannel('plugins.flutter.mika/appinfo');

  @override
  void onInit() {
    super.onInit();

    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    state.qqRespSubs = TencentKitPlatform.instance.respStream().listen(
          _qqListenLogin,
        );
    state.wxRespSubs = WechatKitPlatform.instance.respStream().listen(
          _wxListenLogin,
        );

    if (AppUtils.getChannel() == 'huawei') {
      state.isHW.value = true;
    }
    // state.isHW.value = true;

    if (Platform.isIOS) {
      state.isShowAppleLogin.value = true;
      getIdfa();
      //获取qq wx是否安装
      _getQQWXInstall();
    }
  }

  @override
  void onClose() {
    state.qqRespSubs.cancel();
    state.wxRespSubs.cancel();
    super.onClose();
  }

  Future<void> _getQQWXInstall() async {
    var isQQInstalled = await TencentKitPlatform.instance.isQQInstalled();
    var isWxInstalled = await WechatKitPlatform.instance.isInstalled();

    state.isQQInstalled.value = isQQInstalled;
    state.isWXInstalled.value = isWxInstalled;
    // state.isQQInstalled.value = false;
    // state.isWXInstalled.value = false;
  }

  /// QQ登录------------------------------------------------------
  Future<void> _qqListenLogin(TencentResp resp) async {
    if (resp is TencentLoginResp) {
      final openId = resp.openid;
      if (openId?.isNotEmpty != true) {
        _hidLoading();
        MyToastUtil.showFormalToast("登录失败，请重新登录");
        ssReportSSEEvent("login_error",
            parameters: {"login_type": 'QQ', "error_type": '超时20s上报'});
        return;
      }
      state.qqLoginResp = resp;
      final String content = 'login: ${resp.openid} - ${resp.accessToken}';
      print("QQ登录1：$content");

      if ((state.qqLoginResp?.isSuccessful ?? false) &&
          !(state.qqLoginResp!.isExpired ?? true)) {
        print("QQ登录2：成功");
        final TencentUserInfoResp resp = await TencentApi.getUserInfo(
          appId: LoginConstant.QQ_APP_ID,
          openid: state.qqLoginResp!.openid!,
          accessToken: state.qqLoginResp!.accessToken!,
        );
        if (resp.isSuccessful) {
          login(
              openId!,
              null,
              resp.nickname,
              resp.headImgUrl,
              /*resp.gender ?? */
              '女',
              '',
              '',
              "QQ");
        } else {
          _hidLoading();
          print("QQ登录3：${resp.msg}");
          MyToastUtil.showFormalToast("登录失败，请重新登录");
          ssReportSSEEvent("login_error",
              parameters: {"login_type": 'QQ', "error_type": 'QQ授权失败'});
        }
      } else {
        _hidLoading();
        MyToastUtil.showFormalToast("登录失败，请重新登录");
        ssReportSSEEvent("login_error",
            parameters: {"login_type": 'QQ', "error_type": 'QQ授权失败'});
        print("QQ登录4：失败");
      }
    }
  }

  bool isLoading = false;

  _showLogin() {
    if (isLoading) {
      return;
    }
    isLoading = true;
    showPublicNetWorkProgressDialog();
  }

  _hidLoading() {
    if (isLoading) {
      if (Get.isDialogOpen == true &&
          Get.rawRoute?.settings.name == 'PublicNetWorkProgressDialog') {
        Get.back();
      }
    }
  }

  Future<void> qqLogin() async {
    await TencentKitPlatform.instance.setIsPermissionGranted(granted: true);
    await TencentKitPlatform.instance.registerApp(
      appId: LoginConstant.QQ_APP_ID,
      universalLink: LoginConstant.QQ_UNIVERSALLINK,
    );
    var isQQInstalled = await TencentKitPlatform.instance.isQQInstalled();
    if (isQQInstalled) {
      _showLogin();
      if (Platform.isIOS) {
        Future.delayed(const Duration(seconds: 20), () {
          _hidLoading();
        });
      }

      TencentKitPlatform.instance.login(
        scope: <String>[TencentScope.kGetSimpleUserInfo],
      );
    } else {
      MyToastUtil.showFormalToast("没有安装QQ");
      ssReportSSEEvent("login_error",
          parameters: {"login_type": 'QQ', "error_type": '没有安装QQ'});
    }
  }

  /// 微信登录------------------------------------------------------
  Future<void> _wxListenLogin(WechatResp resp) async {
    if (resp is WechatAuthResp) {
      final code = resp.code;
      if (code?.isNotEmpty != true) {
        _hidLoading();
        MyToastUtil.showFormalToast("登录失败，请重新登录");
        ssReportSSEEvent("login_error",
            parameters: {"login_type": '微信', "error_type": '超时20s上报'});
        return;
      }

      state.wxLoginResp = resp;
      print("微信登录1：${resp.errorCode} ${resp.errorMsg}");
      if (state.wxLoginResp != null && state.wxLoginResp!.isSuccessful) {
        final WechatAccessTokenResp accessTokenResp =
            await WechatExtension.getAccessTokenUnionID(
          appId: LoginConstant.WX_APP_ID,
          appSecret: LoginConstant.WX_APP_SECRET,
          code: state.wxLoginResp!.code!,
        );
        if (accessTokenResp.isSuccessful) {
          final WechatUserInfoResp userInfoResp =
              await WechatExtension.getUserInfoUnionID(
            openId: accessTokenResp.openid!,
            accessToken: accessTokenResp.accessToken!,
          );
          if (userInfoResp.isSuccessful) {
            login(
                userInfoResp.openid!,
                userInfoResp.unionid,
                userInfoResp.nickname,
                userInfoResp.headimgurl,
                /*userInfoResp.sex == 1 ? '男' : */
                '女',
                userInfoResp.openid!,
                '',
                "微信");
          } else {
            _hidLoading();
            MyToastUtil.showFormalToast("登录失败，请重新登录");
            print('微信登录失败1：${userInfoResp.errorMsg}');
            ssReportSSEEvent("login_error", parameters: {
              "login_type": '微信',
              "error_type": userInfoResp.errorMsg
            });
          }
        } else {
          _hidLoading();
          MyToastUtil.showFormalToast("登录失败，请重新登录");
          print('微信登录失败2：${accessTokenResp.errorMsg}');
          ssReportSSEEvent("login_error",
              parameters: {"login_type": '微信', "error_type": '微信授权失败'});
        }
      }
    }
  }

  Future<void> wxLogin() async {
    await WechatKitPlatform.instance.registerApp(
      appId: LoginConstant.WX_APP_ID,
      universalLink: LoginConstant.WX_UNIVERSALLINK,
    );
    var isWxInstalled = await WechatKitPlatform.instance.isInstalled();
    if (isWxInstalled) {
      _showLogin();
      // 添加一个延迟20s执行
      Future.delayed(const Duration(seconds: 20), () {
        _hidLoading();
      });

      WechatKitPlatform.instance.auth(
        scope: <String>[WechatScope.kSNSApiUserInfo],
        state: 'auth',
      );
    } else {
      MyToastUtil.showFormalToast("没有安装微信");
      ssReportSSEEvent("login_error",
          parameters: {"login_type": 'QQ', "error_type": '没有安装微信'});
    }
  }

  /// Apple 登录方法
  Future<void> appleLogin() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      print(
          "授权成功: ${credential.userIdentifier}, ${credential.givenName},${credential.authorizationCode}");
      login(
          credential.userIdentifier ?? Appinfo.deviceId,
          null,
          credential.givenName,
          '',
          '女',
          '',
          credential.authorizationCode,
          "appleID");
    } catch (e) {
      MyToastUtil.showFormalToast('apple授权失败');
      ssReportSSEEvent("login_error",
          parameters: {"login_type": 'appleID', "error_type": '苹果授权失败'});
    }
  }

  /// 协议切换
  selectAgreement() {
    if (!state.isSelect.value) {
      state.isSelect.value = true;
    } else {
      state.isSelect.value = false;
    }
  }

  /// 登录检查（协议）
  loginInspect(String type) {
    if (!state.isSelect.value) {
      showDialog(
        context: Get.context!,
        barrierColor: ColorUtil.color_70A0A0A0,
        barrierDismissible: true,
        builder: (BuildContext context) {
          return PopScope(
            canPop: false,
            child: LoginPrivacyDialog(
              onCancel: () {},
              onConfirm: () {
                state.isSelect.value = true;
                state.loginType.value = type;
                switch (type) {
                  case "APPLE":
                    appleLogin();
                    break;
                  case "QQ":
                    qqLogin();
                    break;
                  case "WECHAT":
                    wxLogin();
                    break;
                }
              },
            ),
          );
        },
      );
    } else {
      state.loginType.value = type;
      switch (type) {
        case "APPLE":
          appleLogin();
          break;
        case "QQ":
          qqLogin();
          break;
        case "WECHAT":
          wxLogin();
          break;
      }
    }
  }

  /// 设备登录
  devicesLogin() {
    _showLogin();
    Api.instance.client.devicesLogin().then((user) {}).catchError((e) {});
    Api.post((client) {
      return client.devicesLogin();
    }).then((user) {
      _hidLoading();
      if (user != null) {
        ssUserSet({"login_type": "游客"});
        ssSuperProperties({"user_is_logoin": false});
        ssUserSet({"user_is_logoin": false});
        ssUserSet({"account_id": user.code});
        ssSuperProperties({"account_id": user.code});
        final userCenter = Get.find<UserManager>();
        userCenter.setUser(user);
        userCenter.updateUserinfo();
        final isBindInfo = userCenter.user?.isBindInfo() == true;
        if (isBindInfo) {
          Get.offNamed(Routes.home);
        } else {
          Get.offNamed(Routes.information);
        }
      }
    }).catchError((e) {
      ssReportSSEEvent("login_error",
          parameters: {"login_type": "游客", "error_type": e.toString()});
      _hidLoading();
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 正常登录
  login(String uid, String? unionId, String? name, String? head, String? gender,
      String? openid, String? authorizationCode, String type) {
    Api.post((client) {
      return client.login(
        uid,
        state.loginType.value,
        unionId,
        name,
        head,
        gender,
        openid,
        authorizationCode,
      );
    }).then((user) async {
      _hidLoading();
      if (user != null) {
        userCenter.setUser(user);
        ssSuperProperties({"user_is_logoin": true});
        ssUserSet({"login_type": type});
        ssUserSet({"user_is_logoin": true});
        ssUserSet({"account_id": user.code});
        ssSuperProperties({"account_id": user.code});
        ssReportSSEEvent('login', parameters: {'login_type': type});
        await userCenter.syncAllData(updateUserInfo: true);
        final isBindInfo = userCenter.user?.isBindInfo() == true;
        Get.back();
        try {
          Get.find<MainPageLogic>()?.forceFreshLottie();
        } catch (e) {
          print(e);
          print("没获取到");
        }
        if (isBindInfo) {
          Get.offNamed(Routes.home);
        } else {
          Get.offNamed(Routes.information);
        }
      }
    }).catchError((e) {
      ssReportSSEEvent("login_error",
          parameters: {"login_type": type, "error_type": e.toString()});
      _hidLoading();
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  Future<void> getIdfa() async {
    await methodChannel.invokeMethod<Map>('getIdfa');
  }
}
