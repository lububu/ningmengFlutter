import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_ttad/plugin_ttad.dart';
import 'package:plugin_ttad/plugin_ttad_platform_interface.dart';
import 'package:plugin_ttad/plugin_ttad_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockPluginTtadPlatform
    with MockPlatformInterfaceMixin
    implements PluginTtadPlatform {

  @override
  Future<Map> getTTADInfo(Map map) => Future.value({});

  @override
  agreePrivacy(bool agree) {
    throw UnimplementedError();
  }

  @override
  Future<Map> launchAndroidAppStore() {
    throw UnimplementedError();
  }

  @override
  Future<void> appIconBadgeNumber(int badgeNumber) {
    throw UnimplementedError();
  }
}

void main() {
  final PluginTtadPlatform initialPlatform = PluginTtadPlatform.instance;

  test('$MethodChannelPluginTtad is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelPluginTtad>());
  });

  test('getPlatformVersion', () async {
    TTADInfo pluginTtadPlugin = TTADInfo();
    MockPluginTtadPlatform fakePlatform = MockPluginTtadPlatform();
    PluginTtadPlatform.instance = fakePlatform;

    expect(await pluginTtadPlugin.getTTADInfo({}), '');
  });
}
