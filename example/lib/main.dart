import 'package:flutter/material.dart';
import 'dart:async';

import 'package:sms_flutter/sms_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _smsFlutterPlugin = SmsFlutter();
  String _status = '';
  final _numberController = TextEditingController();
  final _messageController = TextEditingController();

  Future<void> sendSms() async {
    bool hasPermission = await _smsFlutterPlugin.hasPermission();
    if (!hasPermission) {
      hasPermission = await _smsFlutterPlugin.requestPermission();
    }

    if (!hasPermission) {
      setState(() {
        _status = 'Permission denied.';
      });
      return;
    }

    try {
      final success = await _smsFlutterPlugin.sendSms(
        address: _numberController.text,
        message: _messageController.text,
      );
      setState(() {
        _status = success ? 'SMS sent successfully.' : 'Failed to send SMS.';
      });
    } catch (e) {
      setState(() {
        _status = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('SMS Plugin Example')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _numberController,
                decoration: const InputDecoration(labelText: 'Phone Number'),
                keyboardType: TextInputType.phone,
              ),
              TextField(
                controller: _messageController,
                decoration: const InputDecoration(labelText: 'Message'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: sendSms, child: const Text('Send SMS')),
              const SizedBox(height: 16),
              Text(_status),
            ],
          ),
        ),
      ),
    );
  }
}
