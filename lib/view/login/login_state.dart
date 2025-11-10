import 'dart:async';

import 'package:get/get.dart';
import 'package:tencent_kit/tencent_kit.dart';
import 'package:wechat_kit/wechat_kit.dart';

import '../../core/utils/tencent/model/tencent_api_resp.dart';

class LoginState {
  LoginState() {
    ///Initialize variables
  }

  /// 状态栏高度
  var statusBarHeight = 0.0.obs;

  /// QQ登录
  late StreamSubscription<TencentResp> qqRespSubs;
  late TencentLoginResp? qqLoginResp;

  /// 微信登录
  late StreamSubscription<WechatResp> wxRespSubs;
  late WechatAuthResp? wxLoginResp;

  /// 是否勾选协议
  var isSelect = false.obs;

  /// 是否显示Apple登录
  var isShowAppleLogin = false.obs;

  /// 登录类型
  var loginType = ''.obs;

  /// 微信unionId
  var unionId = ''.obs;

  /// 是否是华为手机
  var isHW = false.obs;

  ///是否安装qq
  var isQQInstalled = true.obs;

  ///是否安装微信
  var isWXInstalled = true.obs;

}
