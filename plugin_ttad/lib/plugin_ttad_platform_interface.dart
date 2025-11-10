import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'plugin_ttad_method_channel.dart';

abstract class PluginTtadPlatform extends PlatformInterface {
  /// Constructs a PluginTtadPlatform.
  PluginTtadPlatform() : super(token: _token);

  static final Object _token = Object();

  static PluginTtadPlatform _instance = MethodChannelPluginTtad();

  /// The default instance of [PluginTtadPlatform] to use.
  ///
  /// Defaults to [MethodChannelPluginTtad].
  static PluginTtadPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [PluginTtadPlatform] when
  /// they register themselves.
  static set instance(PluginTtadPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<Map> getTTADInfo(Map map);

  Future<void> agreePrivacy(bool agree);

  Future<void> launchAndroidAppStore();

  Future<void> appIconBadgeNumber(int badgeNumber);
}
