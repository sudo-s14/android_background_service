import 'package:flutter_foreground_task/flutter_foreground_task.dart';

import '../models/switch_state.dart';
import '../sdk/stub_switch_sdk.dart';
import '../sdk/switch_sdk.dart';
import 'storage_keys.dart';

class SwitchTaskHandler extends TaskHandler {
  SwitchSdk? _sdk;

  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {
    final sdk = StubSwitchSdk();
    _sdk = sdk;

    sdk.setOnSwitchStateChangeListener((bool isOn) async {
      final state = isOn ? SwitchState.on : SwitchState.off;
      final stateString = state.toStorageString();

      // Persist to SharedPreferences so UI can read on cold launch.
      await FlutterForegroundTask.saveData(
        key: StorageKeys.switchState,
        value: stateString,
      );

      // Send to UI if it's listening.
      FlutterForegroundTask.sendDataToMain(stateString);

      // Update the notification text.
      await FlutterForegroundTask.updateService(
        notificationText: 'Switch is ${state.name.toUpperCase()}',
      );
    });

    sdk.start();
  }

  @override
  void onRepeatEvent(DateTime timestamp) {
    // Not used — we rely on SDK callbacks, not periodic polling.
  }

  @override
  Future<void> onDestroy(DateTime timestamp, bool isTimeout) async {
    _sdk?.dispose();
    _sdk = null;
  }
}
