import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'sms_flutter_method_channel.dart';

abstract class SmsFlutterPlatform extends PlatformInterface {
  /// Constructs a SmsFlutterPlatform.
  SmsFlutterPlatform() : super(token: _token);

  static final Object _token = Object();

  static SmsFlutterPlatform _instance = MethodChannelSmsFlutter();

  /// The default instance of [SmsFlutterPlatform] to use.
  ///
  /// Defaults to [MethodChannelSmsFlutter].
  static SmsFlutterPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [SmsFlutterPlatform] when
  /// they register themselves.
  static set instance(SmsFlutterPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<bool> hasPermission() {
    throw UnimplementedError('hasPermission() has not been implemented.');
  }

  Future<bool> requestPermission() {
    throw UnimplementedError('requestPermission() has not been implemented.');
  }

  Future<bool> sendSms(String address, String message) {
    throw UnimplementedError('sendSms() has not been implemented.');
  }
}
