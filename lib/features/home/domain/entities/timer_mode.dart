enum TimerMode {
  focus,
  shortBreak,
  longBreak;

  int get durationInMinutes {
    switch (this) {
      case TimerMode.focus:
        return 25;
      case TimerMode.shortBreak:
        return 5;
      case TimerMode.longBreak:
        return 15;
    }
  }

  String get displayName {
    switch (this) {
      case TimerMode.focus:
        return 'Focus';
      case TimerMode.shortBreak:
        return 'Short Break';
      case TimerMode.longBreak:
        return 'Long Break';
    }
  }
}
