import 'package:flutter/material.dart';
import 'package:focus_time/core/theme/app_colors.dart';

class TasksFloatingActionButton extends StatelessWidget {
  final VoidCallback onPressed;

  const TasksFloatingActionButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 80),
      child: FloatingActionButton.extended(
        onPressed: onPressed,
        backgroundColor: AppColors.accentPrimary,
        foregroundColor: AppColors.textPrimary,
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
      ),
    );
  }
}
