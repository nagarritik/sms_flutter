import 'package:flutter_test/flutter_test.dart';
import 'package:sms_flutter/sms_flutter.dart';
import 'package:sms_flutter/sms_flutter_platform_interface.dart';
import 'package:sms_flutter/sms_flutter_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSmsFlutterPlatform
    with MockPlatformInterfaceMixin
    implements SmsFlutterPlatform {
  @override
  Future<bool> hasPermission() => Future.value(true);

  @override
  Future<bool> requestPermission() => Future.value(true);

  @override
  Future<bool> sendSms(String address, String message) => Future.value(true);
}

void main() {
  final SmsFlutterPlatform initialPlatform = SmsFlutterPlatform.instance;

  test('$MethodChannelSmsFlutter is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelSmsFlutter>());
  });

  test('sendSms', () async {
    SmsFlutter smsFlutterPlugin = SmsFlutter();
    MockSmsFlutterPlatform fakePlatform = MockSmsFlutterPlatform();
    SmsFlutterPlatform.instance = fakePlatform;

    expect(
      await smsFlutterPlugin.sendSms(address: '123', message: 'test'),
      true,
    );
  });
}
