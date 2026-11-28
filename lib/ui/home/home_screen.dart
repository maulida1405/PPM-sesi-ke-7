import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../core/formatters.dart';
import '../core/state_views.dart';
import 'home_view_model.dart';

/// Beranda: kuliah hari ini dan tugas yang belum selesai.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = HomeViewModel(
      context.read<ScheduleRepository>(),
      context.read<TaskRepository>(),
    )..load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beranda')),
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

          final courses = _viewModel.todayCourses;
          final tasks = _viewModel.pendingTasks;

          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.waving_hand),
                  title: const Text('Halo, Nadia!'),
                  subtitle: Text(
                    '${dayName(_viewModel.weekday)}, '
                    '${formatDate(DateTime.now())}',
                  ),
                ),
              ),
              const SectionTitle('Kuliah Hari Ini'),
              if (courses.isEmpty)
                const Card(
                  child: ListTile(
                    leading: Icon(Icons.weekend),
                    title: Text('Tidak ada kuliah hari ini'),
                  ),
                )
              else
                for (final course in courses)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.school),
                      title: Text(course.name),
                      subtitle: Text(
                        '${course.startTime} - ${course.endTime} • '
                        '${course.room}',
                      ),
                    ),
                  ),
              SectionTitle('Tugas Belum Selesai (${tasks.length})'),
              if (tasks.isEmpty)
                const Card(
                  child: ListTile(
                    leading: Icon(Icons.check_circle),
                    title: Text('Semua tugas sudah selesai'),
                  ),
                )
              else
                for (final task in tasks)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.assignment),
                      title: Text(task.title),
                      subtitle: Text(
                        '${task.courseName} • '
                        'Tenggat ${formatDate(task.dueDate)}',
                      ),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
