import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/view/contact/contact_logic.dart';

/// An implementation of [PluginTtadPlatform] that uses method channels.
class MethodChannelNotification {
  /// The method channel used to interact with the native platform.
  // @visibleForTesting
  static MethodChannelNotification instance = MethodChannelNotification();

  final methodChannel =
      const MethodChannel('plugins.flutter.mika/notification');

  // 注册回调处理函数
  void setupNotiCallback() {
    methodChannel.setMethodCallHandler((call) async {
      switch (call.method) {
        case 'getNotificationMsg':
          final Map message = call.arguments;
          // print('收到原生回调: $message');
          if (message['type'] == 1) {
           openChat();
          }

          // 执行 Dart 回调逻辑
          return 'Flutter 已收到消息';

        default:
          print("未实现的方法");
      }
    });
  }
}
