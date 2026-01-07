import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/tasks_bloc.dart';
import '../bloc/tasks_event.dart';
import '../bloc/tasks_state.dart';
import '../widgets/task_list.dart';
import '../widgets/create_task_bottom_sheet.dart';
import '../widgets/empty_tasks_state.dart';
import '../widgets/tasks_floating_action_button.dart';
import '../../domain/entities/task_category.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TasksBloc>().add(const TasksLoaded());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasks')),
      body: BlocBuilder<TasksBloc, TasksState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.tasks.isEmpty) {
            return EmptyTasksState(
              onCreateTask: () => _showCreateTaskSheet(context),
            );
          }

          return TaskList(
            tasks: state.tasks,
            activeTask: state.activeTask,
            onTaskToggled: (taskId) {
              context.read<TasksBloc>().add(TaskToggled(taskId));
            },
            onTaskDeleted: (taskId) {
              context.read<TasksBloc>().add(TaskDeleted(taskId));
            },
            onTaskActivated: (taskId) {
              context.read<TasksBloc>().add(TaskActivated(taskId));
            },
          );
        },
      ),
      floatingActionButton: TasksFloatingActionButton(
        onPressed: () => _showCreateTaskSheet(context),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  void _showCreateTaskSheet(BuildContext context) {
    CreateTaskBottomSheet.show(
      context: context,
      onCreateTask:
          ({
            required String title,
            required TaskCategory category,
            required int estimatedSessions,
            String? note,
          }) {
            context.read<TasksBloc>().add(
              TaskAdded(
                title: title,
                category: category,
                estimatedSessions: estimatedSessions,
                note: note,
              ),
            );
          },
    );
  }

}
