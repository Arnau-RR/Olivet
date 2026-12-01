import 'package:flutter/foundation.dart';

class OlivetLoadingController {
  OlivetLoadingController._();

  static final ValueNotifier<bool> _notifier = ValueNotifier<bool>(false);

  static bool _manualLoading = false;
  static int _activeOperations = 0;

  static ValueListenable<bool> get listenable => _notifier;

  static void setLoading(bool value) {
    _manualLoading = value;
    _refresh();
  }

  static Future<T> during<T>(Future<T> Function() operation) async {
    _activeOperations++;
    _refresh();

    try {
      return await operation();
    } finally {
      _activeOperations--;
      _refresh();
    }
  }

  static void _refresh() {
    _notifier.value = _manualLoading || _activeOperations > 0;
  }
}
