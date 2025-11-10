import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appinfo/appinfo_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  MethodChannelAppinfo platform = MethodChannelAppinfo();
  const MethodChannel channel = MethodChannel('appinfo');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (MethodCall methodCall) async {
        return '';
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

  test('getAppInfo', () async {
    expect(await platform.getAppInfo(), '');
  });
}
