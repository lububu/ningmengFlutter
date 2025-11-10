// ignore_for_file: unused_import

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'appinfo_platform_interface.dart';

/// An implementation of [AppinfoPlatform] that uses method channels.
class MethodChannelAppinfo extends AppinfoPlatform {
  /// The method channel used to interact with the native platform.

  final methodChannel = const MethodChannel('plugins.flutter.mika/appinfo');

  @override
  Future<Map> getAppInfo() async {
    final info = await methodChannel.invokeMethod<Map>('getAppInfo');
    return info ?? {};
  }
  @override
  Future<Map> getAppAction() async {
    final info = await methodChannel.invokeMethod<Map>('getAppAction');
    return info ?? {};
  }
}
