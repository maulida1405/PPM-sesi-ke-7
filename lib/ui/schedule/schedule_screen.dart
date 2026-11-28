import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/schedule_repository.dart';
import '../core/state_views.dart';
import 'schedule_view_model.dart';

/// Jadwal kuliah per hari.
class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  late final ScheduleViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = ScheduleViewModel(context.read<ScheduleRepository>())..load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jadwal Kuliah')),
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

          final courses = _viewModel.coursesForSelectedDay;

          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 1, label: Text('Sen')),
                  ButtonSegment(value: 2, label: Text('Sel')),
                  ButtonSegment(value: 3, label: Text('Rab')),
                  ButtonSegment(value: 4, label: Text('Kam')),
                  ButtonSegment(value: 5, label: Text('Jum')),
                ],
                selected: {_viewModel.selectedDay},
                onSelectionChanged: (selection) {
                  _viewModel.selectDay(selection.first);
                },
              ),
              const SizedBox(height: 12),
              if (courses.isEmpty)
                const Card(
                  child: ListTile(
                    leading: Icon(Icons.event_busy),
                    title: Text('Tidak ada kuliah'),
                  ),
                )
              else
                for (final course in courses)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.menu_book),
                      title: Text(
                        course.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        '${course.startTime} - ${course.endTime}\n'
                        '${course.room} • ${course.lecturer}',
                      ),
                      isThreeLine: true,
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
