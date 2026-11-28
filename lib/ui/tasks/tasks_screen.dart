import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/task_repository.dart';
import '../core/formatters.dart';
import '../core/state_views.dart';
import 'tasks_view_model.dart';

/// Daftar tugas dengan CheckboxListTile.
class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  late final TasksViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = TasksViewModel(context.read<TaskRepository>())..load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tugas')),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          if (_viewModel.isLoading) return const LoadingView();
          if (_viewModel.error != null) {
            return ErrorView(
              message: _viewModel.error!,
              onRetry: _viewModel.load,
            );
          }

          final pending = _viewModel.pendingTasks;
          final completed = _viewModel.completedTasks;

          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              SectionTitle('Belum Selesai (${pending.length})'),
              if (pending.isEmpty)
                const Card(
                  child: ListTile(title: Text('Tidak ada tugas tertunda')),
                )
              else
                for (final task in pending)
                  Card(
                    child: CheckboxListTile(
                      value: task.isDone,
                      onChanged: (_) => _viewModel.toggleTask(task.id),
                      title: Text(task.title),
                      subtitle: Text(
                        '${task.courseName} • '
                        'Tenggat ${formatDate(task.dueDate)}',
                      ),
                    ),
                  ),
              SectionTitle('Selesai (${completed.length})'),
              if (completed.isEmpty)
                const Card(
                  child: ListTile(title: Text('Belum ada tugas selesai')),
                )
              else
                for (final task in completed)
                  Card(
                    child: CheckboxListTile(
                      value: task.isDone,
                      onChanged: (_) => _viewModel.toggleTask(task.id),
                      title: Text(
                        task.title,
                        style: const TextStyle(
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      subtitle: Text(task.courseName),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
