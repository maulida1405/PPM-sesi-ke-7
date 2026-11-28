import 'package:flutter/foundation.dart';

import '../../domain/models/task.dart';
import '../services/campus_service.dart';

/// Repository tugas. Karena ChangeNotifier, semua yang mendengarkan
/// (Beranda, tab Tugas, badge) ikut berubah saat tugas dicentang.
class TaskRepository extends ChangeNotifier {
  final CampusService _service;

  TaskRepository(this._service);

  List<Task> _tasks = [];
  Future<void>? _loading;

  List<Task> get tasks => List.unmodifiable(_tasks);

  List<Task> get pendingTasks {
    final result = _tasks.where((t) => !t.isDone).toList();
    result.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return result;
  }

  List<Task> get completedTasks => _tasks.where((t) => t.isDone).toList();

  int get pendingCount => _tasks.where((t) => !t.isDone).length;

  /// Memuat tugas sekali saja; beberapa pemanggil berbagi satu proses.
  Future<void> loadTasks() => _loading ??= _fetchTasks();

  Future<void> _fetchTasks() async {
    try {
      _tasks = await _service.fetchTasks();
      notifyListeners();
    } catch (_) {
      _loading = null; // supaya bisa dicoba lagi
      rethrow;
    }
  }

  /// Mencentang / membatalkan centang tugas.
  void toggleTask(String id) {
    _tasks = [
      for (final task in _tasks)
        if (task.id == id) task.copyWith(isDone: !task.isDone) else task,
    ];
    notifyListeners();
  }
}
