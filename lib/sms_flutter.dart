
import 'sms_flutter_platform_interface.dart';

class SmsFlutter {
  Future<String?> getPlatformVersion() {
    return SmsFlutterPlatform.instance.getPlatformVersion();
  }
}
