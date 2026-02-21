import 'package:flutter_foreground_task/flutter_foreground_task.dart';

class ServiceManager {
  ServiceManager._();

  static void init() {
    FlutterForegroundTask.init(
      androidNotificationOptions: AndroidNotificationOptions(
        channelId: 'switch_monitor_service',
        channelName: 'Switch Monitor Service',
        channelDescription: 'Monitors hardware switch state',
        channelImportance: NotificationChannelImportance.LOW,
        priority: NotificationPriority.LOW,
      ),
      iosNotificationOptions: const IOSNotificationOptions(
        showNotification: false,
      ),
      foregroundTaskOptions: ForegroundTaskOptions(
        autoRunOnBoot: true,
        autoRunOnMyPackageReplaced: true,
        allowWakeLock: true,
        eventAction: ForegroundTaskEventAction.nothing(),
      ),
    );
  }

  static Future<ServiceRequestResult> startService({
    required Function callback,
  }) async {
    if (await FlutterForegroundTask.isRunningService) {
      return await FlutterForegroundTask.restartService();
    }

    return await FlutterForegroundTask.startService(
      serviceId: 200,
      notificationTitle: 'Switch Monitor',
      notificationText: 'Waiting for switch state...',
      callback: callback,
    );
  }

  static Future<ServiceRequestResult> stopService() async {
    return await FlutterForegroundTask.stopService();
  }
}
