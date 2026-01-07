import 'package:flutter/material.dart';
import 'package:focus_time/core/theme/app_colors.dart';
import '../../domain/entities/statistics.dart';
import '../../../tasks/domain/entities/task.dart';
import '../utils/task_statistics_helper.dart';
import 'stat_row.dart';

class TaskStatisticsCard extends StatelessWidget {
  final Statistics statistics;
  final List<Task> tasks;

  const TaskStatisticsCard({
    super.key,
    required this.statistics,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.glassBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.glowPrimary,
            blurRadius: 15,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Task Statistics',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          _buildStatisticsRows(context),
        ],
      ),
    );
  }

  Widget _buildStatisticsRows(BuildContext context) {
    final completedTasks = TaskStatisticsHelper.getCompletedTasksCount(tasks);
    final totalEstimatedSessions =
        TaskStatisticsHelper.getTotalEstimatedSessions(tasks);
    final mostFocusedCategory = TaskStatisticsHelper.getMostFocusedCategory(
      tasks,
    );

    return Column(
      children: [
        StatRow(
          icon: Icons.check_circle,
          label: 'Completed Tasks',
          value: '$completedTasks',
          color: AppColors.accentSecondary,
        ),
        const SizedBox(height: 16),
        StatRow(
          icon: Icons.timer,
          label: 'Planned Sessions',
          value: '$totalEstimatedSessions',
          color: AppColors.accentPrimary,
        ),
        const SizedBox(height: 16),
        StatRow(
          icon: mostFocusedCategory?.icon ?? Icons.category,
          label: 'Top Category',
          value: mostFocusedCategory?.displayName ?? 'None',
          color: AppColors.accentTertiary,
        ),
      ],
    );
  }
}
