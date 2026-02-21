import 'package:flutter/material.dart';

import '../models/switch_state.dart';

class SwitchStateWidget extends StatelessWidget {
  final SwitchState state;

  const SwitchStateWidget({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final (icon, label, color) = switch (state) {
      SwitchState.on => (Icons.toggle_on, 'ON', Colors.green),
      SwitchState.off => (Icons.toggle_off, 'OFF', Colors.red),
      SwitchState.unknown => (Icons.help_outline, 'UNKNOWN', Colors.orange),
    };

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 96, color: color),
        const SizedBox(height: 16),
        Text(
          label,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
