import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../../domain/entities/timer_mode.dart';
import '../../../tasks/presentation/bloc/tasks_bloc.dart';
import '../../../tasks/presentation/bloc/tasks_state.dart';
import '../utils/timer_mode_helper.dart';
import '../utils/timer_control_helper.dart';
import '../widgets/animated_timer.dart';
import '../widgets/task_display.dart';
import '../widgets/motivational_quote.dart';
import '../widgets/timer_tab_bar.dart';
import '../widgets/timer_control_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_onTabChanged);

    // Загружаем активную задачу при инициализации
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeBloc>().add(const HomeLoadActiveTask());
    });
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;

    final bloc = context.read<HomeBloc>();
    final newMode = TimerModeHelper.getModeFromTabIndex(_tabController.index);

    if (bloc.state.currentMode != newMode) {
      bloc.add(HomeTimerSkipped());
      Future.microtask(() {
        bloc.add(HomeModeChanged(newMode));
      });
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocListener<TasksBloc, TasksState>(
          listener: (context, tasksState) {
            context.read<HomeBloc>().add(const HomeLoadActiveTask());
          },
          child: BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              _syncTabController(state.currentMode);

              return Column(
                children: [
                  TimerTabBar(controller: _tabController),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          AnimatedTimer(
                            formattedTime: state.formattedTime,
                            progress: state.progress,
                            isRunning: state.isRunning,
                            modeLabel: state.currentMode.displayName,
                          ),
                          const SizedBox(height: 32),
                          _buildTimerControls(context, state),
                          const SizedBox(height: 32),
                          TaskDisplay(activeTask: state.activeTask),
                          const SizedBox(height: 16),
                          const MotivationalQuote(),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _syncTabController(TimerMode currentMode) {
    final currentIndex = TimerModeHelper.getTabIndex(currentMode);
    if (_tabController.index != currentIndex) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _tabController.animateTo(currentIndex);
      });
    }
  }

  Widget _buildTimerControls(BuildContext context, HomeState state) {
    return TimerControlButton(
      icon: TimerControlHelper.getControlIcon(state),
      label: TimerControlHelper.getControlLabel(state),
      onPressed: () {
        TimerControlHelper.handleControlTap(
          state,
          () => context.read<HomeBloc>().add(const HomeTimerResumed()),
          () => context.read<HomeBloc>().add(const HomeTimerPaused()),
          () => context.read<HomeBloc>().add(const HomeTimerStarted()),
        );
      },
    );
  }
}
