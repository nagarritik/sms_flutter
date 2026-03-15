# sms_flutter

A Flutter plugin to easily request SMS permissions and send SMS messages.

## Features

* Check if SMS permission is granted.
* Request SMS permission.
* Send SMS messages directly.

## Usage

```dart
import 'package:sms_flutter/sms_flutter.dart';

final sms = SmsFlutter();

// Check if permission is granted
bool hasPermission = await sms.hasPermission();

// Request permission
bool isGranted = await sms.requestPermission();

// Send an SMS
await sms.sendSms(address: '1234567890', message: 'Hello World');
```
