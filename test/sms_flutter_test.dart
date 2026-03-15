import 'package:flutter_test/flutter_test.dart';
import 'package:sms_flutter/sms_flutter.dart';
import 'package:sms_flutter/sms_flutter_platform_interface.dart';
import 'package:sms_flutter/sms_flutter_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSmsFlutterPlatform
    with MockPlatformInterfaceMixin
    implements SmsFlutterPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final SmsFlutterPlatform initialPlatform = SmsFlutterPlatform.instance;

  test('$MethodChannelSmsFlutter is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelSmsFlutter>());
  });

  test('getPlatformVersion', () async {
    SmsFlutter smsFlutterPlugin = SmsFlutter();
    MockSmsFlutterPlatform fakePlatform = MockSmsFlutterPlatform();
    SmsFlutterPlatform.instance = fakePlatform;

    expect(await smsFlutterPlugin.getPlatformVersion(), '42');
  });
}
