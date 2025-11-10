import 'dart:convert';

import 'package:event_bus/event_bus.dart';
import 'package:flutter_baidu_mapapi_map/flutter_baidu_mapapi_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/bean/global_config.dart';
import 'package:mika/core/constant/Configs.dart';
import 'package:mika/core/utils/aliyun_oss_util.dart';
import 'package:mika/core/utils/app_utils.dart';
import 'package:mika/event/sync_event_base.dart';
import 'package:mika/main.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/channel/method_channel_util.dart';
import 'package:mika/utils/channel/method_notify_util.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';
// 添加百度地图相关导入
import 'package:flutter_baidu_mapapi_base/flutter_baidu_mapapi_base.dart';

import 'core/utils/my_sp_util.dart';

void fireGlobalEvent(event) {
  App.eventBus.fire(event);
  if (event is SyncEvent) {
    // MessageManager.syncStatusMessage(event.hashCode)
  }
}

EventBus globalEvent() {
  return App.eventBus;
}

/// 初始化app的一些数据,包括三方库什么的
class App {
  // 在同意隐私政策后的初始化
  static initApp() async {
    await AppUtils.updateAppInfo();
    ALiYunOssUtil.getInstance();
    initRongYun();
    await initSSAnalytics();
    updateGlobalConfig();
    MethodChannelNotification.instance.setupNotiCallback();
    BMFMapSDK.setAgreePrivacy(true);

  }

  // 在同意隐私政策前的初始化
  static initRrAgreePrivacy() async {
    await MySPUtil.getInstance();
    await ScreenUtil();
    await Jiffy.setLocale('zh');
    //初始化全局用户管理
    Get.put(UserManager(), permanent: true);

  }

  static EventBus eventBus = EventBus();
  static RCIMIWEngine? engine;
  static int? connectCode = null;

  //  融云sdk初始化,需要在启动时初始化，如果是未登录需要再登录后再次初始化
  static void initRongYun() async {
    final token = Get.find<UserManager>().user?.rong_token;
    final targetId = Get.find<UserManager>().user?.other_user?.code ?? "";
    print('融云初始化token：${token}');
    if (token == null || token.isNotEmpty != true) {
      await engine?.disconnect(false);
      engine?.destroy();
      engine = null;
      MessageManager.messageListener.clear();
      connectCode = -1;
      return;
    }
    if (engine != null && connectCode == 0) {
      return;
    }
    RCIMIWEngineOptions options = RCIMIWEngineOptions.create();
    options.enablePush = true;
    RCIMIWEngine.create(
            Api.TEST_ENV ? Configs.RONGYUN_APPKEY_TEST : Configs.RONGYUN_APPKEY,
            options)
        .then((eg) {
      print('融云初始化${eg}');
      engine = eg;
      //这儿需要去获取token
      eg.onMessageReceived = MessageManager.rongyunMessageHandler;
      eg.onMessageBlocked = MessageManager.rongyunMessageBlocked;
      eg.onPrivateReadReceiptReceived = MessageManager.onPrivateReadReceived;
      eg.onGroupMessageReadReceiptResponseReceived =
          MessageManager.onGroupReadReceived;
      eg.onGroupMessageReadReceiptRequestReceived =
          MessageManager.onGroupReadReceived1;
      engine?.connect(token, 5000, callback:
          RCIMIWConnectCallback(onConnected: (int? code, String? userId) {
        connectCode = code;
        if (code == 0) {
          _startReciveMessage();
        }
        print('融云连接${code}  ${userId}');
      }));
    }).catchError((e) {
      print('融云初始化出错：${e}');
      print(e);
    });
  }

  static void _startReciveMessage() {
    /*final time = Get.find<UserManager>().user?.mika?.start_time;
    final otherInfo = Get.find<UserManager>().user?.other_user?.code;
    if(time?.isNotEmpty!=true || otherInfo?.isNotEmpty!=true){
      return;
    }
    DateTime targetDate = DateTime.parse(time!); // 原始目标日期
    App.engine
        ?.clearMessages(
        RCIMIWConversationType.private,
        otherInfo!,
        null,
        targetDate.millisecondsSinceEpoch,
        RCIMIWMessageOperationPolicy.localRemote)
        .then((_) {});*/
  }

  ///更新全局配置
  static void updateGlobalConfig() {
    final configCache = MySPUtil.getJson("global_config");
    if (configCache != null) {
      globalStoreData.globalConfig.value = GlobalConfig.fromJson(configCache);
    }
    print("全局配置:${jsonEncode(configCache)}");
    Api.post((client) => client.globalConfig()).then((config) {
      print("全局配置:${config.toString()}");
      if (config != null) {
        globalStoreData.globalConfig.value = config;
        MySPUtil.set("global_config", jsonEncode(config));
      }
    }).catchError((e){
      print("全局配置出错:${e.toString()}");
    });
  }
}