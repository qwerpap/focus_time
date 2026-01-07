import 'package:flutter/material.dart';
import 'package:focus_time/core/theme/app_colors.dart';
import '../../domain/entities/task.dart';

class TaskItem extends StatelessWidget {
  final Task task;
  final bool isActive;
  final VoidCallback onToggled;
  final VoidCallback onDeleted;
  final VoidCallback onActivated;

  const TaskItem({
    super.key,
    required this.task,
    required this.isActive,
    required this.onToggled,
    required this.onDeleted,
    required this.onActivated,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive
              ? AppColors.accentPrimary
              : AppColors.glassBorder,
          width: isActive ? 2 : 1,
        ),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: AppColors.glowPrimary,
                  blurRadius: 12,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: ListTile(
        leading: Checkbox(
          value: task.isCompleted,
          onChanged: (_) => onToggled(),
          activeColor: AppColors.accentPrimary,
        ),
        title: Text(
          task.title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            decoration: task.isCompleted
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color: task.isCompleted
                ? AppColors.textTertiary
                : AppColors.textPrimary,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isActive)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.accentPrimary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Active',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.accentPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            else if (!task.isCompleted)
              IconButton(
                icon: const Icon(Icons.radio_button_unchecked),
                onPressed: onActivated,
                color: AppColors.textSecondary,
                tooltip: 'Set as active task',
              ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: onDeleted,
              color: AppColors.errorRed,
              tooltip: 'Delete task',
            ),
          ],
        ),
        onTap: !task.isCompleted ? onActivated : null,
      ),
    );
  }
}
