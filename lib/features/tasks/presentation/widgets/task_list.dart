import 'package:flutter/material.dart';
import 'package:focus_time/core/theme/app_colors.dart';
import '../../domain/entities/task.dart';
import '../utils/tasks_helper.dart';
import 'task_item.dart';

class TaskList extends StatelessWidget {
  final List<Task> tasks;
  final Task? activeTask;
  final Function(String) onTaskToggled;
  final Function(String) onTaskDeleted;
  final Function(String) onTaskActivated;

  const TaskList({
    super.key,
    required this.tasks,
    this.activeTask,
    required this.onTaskToggled,
    required this.onTaskDeleted,
    required this.onTaskActivated,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildIncompleteTasksSection(context),
        _buildCompletedTasksSection(context),
      ],
    );
  }

  Widget _buildIncompleteTasksSection(BuildContext context) {
    final incompleteTasks = TasksHelper.getIncompleteTasks(tasks);

    if (incompleteTasks.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Active Tasks',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        ...incompleteTasks.map(
          (task) => TaskItem(
            task: task,
            isActive: activeTask?.id == task.id,
            onToggled: () => onTaskToggled(task.id),
            onDeleted: () => onTaskDeleted(task.id),
            onActivated: () => onTaskActivated(task.id),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildCompletedTasksSection(BuildContext context) {
    final completedTasks = TasksHelper.getCompletedTasks(tasks);

    if (completedTasks.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Completed Tasks',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        ...completedTasks.map(
          (task) => TaskItem(
            task: task,
            isActive: false,
            onToggled: () => onTaskToggled(task.id),
            onDeleted: () => onTaskDeleted(task.id),
            onActivated: () {},
          ),
        ),
      ],
    );
  }
}
