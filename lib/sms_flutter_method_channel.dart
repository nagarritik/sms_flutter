import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'sms_flutter_platform_interface.dart';

/// An implementation of [SmsFlutterPlatform] that uses method channels.
class MethodChannelSmsFlutter extends SmsFlutterPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('sms_flutter');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }
}
