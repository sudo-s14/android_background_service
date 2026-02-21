import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';

import '../models/switch_state.dart';
import '../service/service_manager.dart';
import '../service/storage_keys.dart';
import 'switch_state_widget.dart';

class HomeScreen extends StatefulWidget {
  final Function startCallback;

  const HomeScreen({super.key, required this.startCallback});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  SwitchState _switchState = SwitchState.unknown;
  bool _serviceRunning = false;

  @override
  void initState() {
    super.initState();
    _loadPersistedState();
    _checkServiceStatus();
    FlutterForegroundTask.addTaskDataCallback(_onTaskData);
  }

  void _onTaskData(Object data) {
    if (data is String && mounted) {
      setState(() {
        _switchState = SwitchState.fromString(data);
      });
    }
  }

  Future<void> _loadPersistedState() async {
    final persisted = await FlutterForegroundTask.getData<String>(
      key: StorageKeys.switchState,
    );
    if (mounted) {
      setState(() {
        _switchState = SwitchState.fromString(persisted);
      });
    }
  }

  Future<void> _checkServiceStatus() async {
    final running = await FlutterForegroundTask.isRunningService;
    if (mounted) {
      setState(() => _serviceRunning = running);
    }
    if (!running) {
      _startService();
    }
  }

  Future<void> _startService() async {
    final result = await ServiceManager.startService(
      callback: widget.startCallback,
    );
    if (result is ServiceRequestSuccess && mounted) {
      setState(() => _serviceRunning = true);
    }
  }

  Future<void> _stopService() async {
    final result = await ServiceManager.stopService();
    if (result is ServiceRequestSuccess && mounted) {
      setState(() {
        _serviceRunning = false;
        _switchState = SwitchState.unknown;
      });
    }
  }

  @override
  void dispose() {
    FlutterForegroundTask.removeTaskDataCallback(_onTaskData);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Switch Monitor')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SwitchStateWidget(state: _switchState),
            const SizedBox(height: 48),
            FilledButton.icon(
              onPressed: _serviceRunning ? _stopService : _startService,
              icon: Icon(_serviceRunning ? Icons.stop : Icons.play_arrow),
              label: Text(_serviceRunning ? 'Stop Service' : 'Start Service'),
            ),
          ],
        ),
      ),
    );
  }
}
