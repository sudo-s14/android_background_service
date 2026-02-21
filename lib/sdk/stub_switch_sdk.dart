import 'dart:async';

import 'switch_sdk.dart';

class StubSwitchSdk implements SwitchSdk {
  Timer? _timer;
  SwitchStateChangeCallback? _callback;
  bool _currentState = false;

  @override
  void setOnSwitchStateChangeListener(SwitchStateChangeCallback callback) {
    _callback = callback;
  }

  @override
  void start() {
    // Fire initial state immediately.
    _callback?.call(_currentState);

    _timer = Timer.periodic(const Duration(seconds: 10), (_) {
      _currentState = !_currentState;
      _callback?.call(_currentState);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;
    _callback = null;
  }
}
