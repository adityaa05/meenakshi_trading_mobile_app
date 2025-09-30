import 'dart:io';

import 'package:flutter/services.dart';

class DeviceInfoHelper {
  static const MethodChannel _channel = MethodChannel(
    "com.meenakshitrading/native_methods",
  );

  static Future<int> getAndroidSdkInt() async {
    if (!Platform.isAndroid) return 0;
    try {
      final sdkInt = await _channel.invokeMethod<int>("getSdkInt");
      return sdkInt ?? 0;
    } catch (e) {
      return 0;
    }
  }
}
