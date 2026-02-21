enum SwitchState {
  on,
  off,
  unknown;

  static SwitchState fromString(String? value) {
    switch (value) {
      case 'on':
        return SwitchState.on;
      case 'off':
        return SwitchState.off;
      default:
        return SwitchState.unknown;
    }
  }

  String toStorageString() {
    switch (this) {
      case SwitchState.on:
        return 'on';
      case SwitchState.off:
        return 'off';
      case SwitchState.unknown:
        return 'unknown';
    }
  }
}
