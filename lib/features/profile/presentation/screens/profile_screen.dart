import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:focus_time/core/theme/app_colors.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';
import '../widgets/user_summary_card.dart';
import '../widgets/focus_level_card.dart';
import '../widgets/weekly_activity_chart.dart';
import '../widgets/task_statistics_card.dart';
import '../widgets/achievements_section.dart';
import '../../../tasks/presentation/bloc/tasks_bloc.dart';
import '../../../tasks/presentation/bloc/tasks_state.dart';
import '../../../home/presentation/bloc/home_bloc.dart';
import '../../../home/presentation/bloc/home_state.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(const ProfileStatisticsLoaded());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocListener<TasksBloc, TasksState>(
          listener: (context, tasksState) {
            context.read<ProfileBloc>().add(const ProfileRefreshRequested());
          },
          child: BlocListener<HomeBloc, HomeState>(
            listener: (context, homeState) {
              context.read<ProfileBloc>().add(const ProfileRefreshRequested());
            },
            child: BlocBuilder<ProfileBloc, ProfileState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.accentPrimary,
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<ProfileBloc>().add(const ProfileStatisticsLoaded());
                  },
                  color: AppColors.accentPrimary,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UserSummaryCard(statistics: state.statistics),
                        const SizedBox(height: 20),
                        FocusLevelCard(statistics: state.statistics),
                        const SizedBox(height: 20),
                        WeeklyActivityChart(statistics: state.statistics),
                        const SizedBox(height: 20),
                        TaskStatisticsCard(
                          statistics: state.statistics,
                          tasks: state.tasks,
                        ),
                        const SizedBox(height: 20),
                        AchievementsSection(statistics: state.statistics),
                        const SizedBox(height: 20),
                        _buildResetButton(context),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResetButton(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () => _showResetDialog(context),
        style: TextButton.styleFrom(
          foregroundColor: AppColors.errorRed,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.restart_alt, size: 20),
            SizedBox(width: 8),
            Text('Reset Statistics'),
          ],
        ),
      ),
    );
  }

  void _showResetDialog(BuildContext context) {
    final profileBloc = context.read<ProfileBloc>();
    
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.cardBg,
        title: Text(
          'Reset Statistics',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        content: Text(
          'Are you sure you want to reset all statistics? This action cannot be undone.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(
              'Cancel',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              profileBloc.add(const ProfileStatisticsReset());
              Navigator.of(dialogContext).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.errorRed,
              foregroundColor: AppColors.textPrimary,
            ),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}