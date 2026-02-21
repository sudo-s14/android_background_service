import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';

import 'ui/home_screen.dart';

class App extends StatelessWidget {
  final Function startCallback;

  const App({super.key, required this.startCallback});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Switch Monitor',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: WithForegroundTask(
        child: HomeScreen(startCallback: startCallback),
      ),
    );
  }
}
