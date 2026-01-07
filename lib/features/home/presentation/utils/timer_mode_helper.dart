import '../../domain/entities/timer_mode.dart';

class TimerModeHelper {
  TimerModeHelper._();

  static int getTabIndex(TimerMode mode) {
    switch (mode) {
      case TimerMode.focus:
        return 0;
      case TimerMode.shortBreak:
        return 1;
      case TimerMode.longBreak:
        return 2;
    }
  }

  static TimerMode getModeFromTabIndex(int index) {
    switch (index) {
      case 0:
        return TimerMode.focus;
      case 1:
        return TimerMode.shortBreak;
      case 2:
        return TimerMode.longBreak;
      default:
        return TimerMode.focus;
    }
  }
}
