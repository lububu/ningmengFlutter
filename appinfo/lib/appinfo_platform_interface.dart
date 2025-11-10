import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'appinfo_method_channel.dart';

abstract class AppinfoPlatform extends PlatformInterface {
  /// Constructs a AppinfoPlatform.
  AppinfoPlatform() : super(token: _token);

  static final Object _token = Object();

  static AppinfoPlatform _instance = MethodChannelAppinfo();

  /// The default instance of [AppinfoPlatform] to use.
  ///
  /// Defaults to [MethodChannelAppinfo].
  static AppinfoPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [AppinfoPlatform] when
  /// they register themselves.
  static set instance(AppinfoPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<Map> getAppInfo() {
    throw UnimplementedError('appInfo() has not been implemented.');
  }

  Future<Map> getAppAction() {
    throw UnimplementedError('appInfo() has not been implemented.');
  }
}
