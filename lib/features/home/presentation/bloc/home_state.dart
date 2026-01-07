import 'package:equatable/equatable.dart';
import '../../domain/entities/timer_mode.dart';
import '../../../tasks/domain/entities/task.dart';

class HomeState extends Equatable {
  final TimerMode currentMode;
  final int remainingSeconds;
  final bool isRunning;
  final bool isPaused;
  final int completedSessions;
  final Task? activeTask;

  const HomeState({
    this.currentMode = TimerMode.focus,
    this.remainingSeconds = 1500, // 25 minutes default
    this.isRunning = false,
    this.isPaused = false,
    this.completedSessions = 0,
    this.activeTask,
  });

  HomeState copyWith({
    TimerMode? currentMode,
    int? remainingSeconds,
    bool? isRunning,
    bool? isPaused,
    int? completedSessions,
    Task? activeTask,
  }) {
    return HomeState(
      currentMode: currentMode ?? this.currentMode,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      isRunning: isRunning ?? this.isRunning,
      isPaused: isPaused ?? this.isPaused,
      completedSessions: completedSessions ?? this.completedSessions,
      activeTask: activeTask ?? this.activeTask,
    );
  }

  String get formattedTime {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  double get progress {
    final totalSeconds = currentMode.durationInMinutes * 60;
    return 1.0 - (remainingSeconds / totalSeconds);
  }

  @override
  List<Object?> get props => [
        currentMode,
        remainingSeconds,
        isRunning,
        isPaused,
        completedSessions,
        activeTask,
      ];
}
