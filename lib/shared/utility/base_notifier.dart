import 'package:flutter/foundation.dart';

class BaseNotifier extends ChangeNotifier {
  bool isDisposed = false;
  @override
  void notifyListeners() {
    if (!isDisposed) {
      super.notifyListeners();
    } else {
      debugPrint("Disposed called after the provider is already disposed.");
    }
  }

  @override
  void dispose() {
    isDisposed = true;
    super.dispose();
  }
}
