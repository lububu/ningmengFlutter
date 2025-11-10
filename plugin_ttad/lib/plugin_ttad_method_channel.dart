import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'plugin_ttad_platform_interface.dart';

/// An implementation of [PluginTtadPlatform] that uses method channels.
class MethodChannelPluginTtad extends PluginTtadPlatform {
  /// The method channel used to interact with the native platform.
  // @visibleForTesting
  final methodChannel = const MethodChannel('plugins.flutter.mika/ttad');

  @override
  Future<Map> getTTADInfo(Map map) async {
    final info = await methodChannel.invokeMethod<Map>('getTTADInfo', map);
    return info ?? {};
  }

  Future<void> agreePrivacy(bool agree) {
    return methodChannel.invokeMethod('agreePrivacy', {'agree': agree});
  }

  @override
  Future<void> launchAndroidAppStore() {
    return methodChannel.invokeMethod('launchAndroidAppStore');
  }

  @override
  Future<void> appIconBadgeNumber(int badgeNumber) {
    return methodChannel
        .invokeMethod('appIconBadgeNumber', {"badgeNumber": badgeNumber});
  }
}
