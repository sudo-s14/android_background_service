typedef SwitchStateChangeCallback = void Function(bool isOn);

abstract class SwitchSdk {
  void setOnSwitchStateChangeListener(SwitchStateChangeCallback callback);
  void start();
  void dispose();
}
