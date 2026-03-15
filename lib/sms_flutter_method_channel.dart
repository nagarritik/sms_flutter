import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'sms_flutter_platform_interface.dart';

/// An implementation of [SmsFlutterPlatform] that uses method channels.
class MethodChannelSmsFlutter extends SmsFlutterPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('sms_flutter');

  @override
  Future<bool> hasPermission() async {
    final bool? result = await methodChannel.invokeMethod<bool>(
      'hasPermission',
    );
    return result ?? false;
  }

  @override
  Future<bool> requestPermission() async {
    final bool? result = await methodChannel.invokeMethod<bool>(
      'requestPermission',
    );
    return result ?? false;
  }

  @override
  Future<bool> sendSms(String address, String message) async {
    final bool? result = await methodChannel.invokeMethod<bool>('sendSms', {
      'address': address,
      'message': message,
    });
    return result ?? false;
  }
}
