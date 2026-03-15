import 'sms_flutter_platform_interface.dart';

class SmsFlutter {
  Future<bool> hasPermission() {
    return SmsFlutterPlatform.instance.hasPermission();
  }

  Future<bool> requestPermission() {
    return SmsFlutterPlatform.instance.requestPermission();
  }

  Future<bool> sendSms({required String address, required String message}) {
    return SmsFlutterPlatform.instance.sendSms(address, message);
  }
}
