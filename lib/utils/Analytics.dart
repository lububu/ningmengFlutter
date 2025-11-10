import 'package:get/get.dart';
import 'package:mika/net/api.dart';
import 'package:thinking_analytics/td_analytics.dart';
import 'package:thinking_analytics/thinking_analytics.dart';

import '../constant/login.dart';
import '../user/user_center.dart';

// 上报事件
ssReportSSEEvent(String eventName,
    {Map<String, dynamic>? parameters,
    void Function(Map<String, dynamic>)? fillParameter}) {
  Map<String, dynamic> pa = parameters ?? {};
  if (fillParameter != null) {
    fillParameter.call(pa);
  }
  TDAnalytics.track(eventName, properties: pa);
}

// 上报首次事件
ssReportFirstSSEEvent(String eventName,
    {Map<String, dynamic>? parameters,
    void Function(Map<String, dynamic>)? fillParameter}) {
  Map<String, dynamic> pa = parameters ?? {};
  if (fillParameter != null) {
    fillParameter.call(pa);
  }
  TDAnalytics.trackEventModel(TrackFirstEventModel(eventName, "", pa));
}

// 设置公共属性
ssSuperProperties(Map<String, dynamic> parameters) {
  TDAnalytics.setSuperProperties(parameters);
}

ssUserSet(Map<String, dynamic> parameters) {
  TDAnalytics.userSet(parameters);
}

ssUserAdd(Map<String, num> parameters) {
  TDAnalytics.userAdd(parameters);
}

ssUserSetOnce(Map<String, dynamic> parameters) {
  TDAnalytics.userSetOnce(parameters, appId: LoginConstant.THINING_KEY);
}

String? taDistinctId;
// 初始化数数
initSSAnalytics() async {
  final config = TDConfig()
    ..appId = LoginConstant.THINING_KEY
    ..serverUrl = LoginConstant.SS_SERVER_URL
    ..setMode(TDMode.NORMAL);

  TDAnalytics.initWithConfig(config);
  TDAnalytics.init(LoginConstant.THINING_KEY, LoginConstant.SS_SERVER_URL);
  TDAnalytics.enableAutoTrack(TDAutoTrackEventType.APP_START |
      TDAutoTrackEventType.APP_END |
      TDAutoTrackEventType.APP_INSTALL |
      TDAutoTrackEventType.APP_CRASH);
  // TDAnalytics.enableLog(true);
  final um = Get.find<UserManager>();
  if (um.user != null) {
    TDAnalytics.login(um.user!.code!);
  }
  ssUserSet({"user_is_prod": Api.TEST_ENV});
  ssSuperProperties({"user_is_prod": Api.TEST_ENV});
  TDAnalytics.getDistinctId().then((value) {
    taDistinctId = value;
  });
}
