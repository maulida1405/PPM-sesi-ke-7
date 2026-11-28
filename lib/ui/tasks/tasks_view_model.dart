import '../../data/repositories/task_repository.dart';
import '../../domain/models/task.dart';
import '../core/loadable_view_model.dart';

/// ViewModel Tugas: daftar belum selesai dan selesai.
class TasksViewModel extends LoadableViewModel {
  final TaskRepository _repository;

  TasksViewModel(this._repository) {
    // Ikut berubah saat repository berubah
    _repository.addListener(notifyListeners);
  }

  List<Task> get pendingTasks => _repository.pendingTasks;

  List<Task> get completedTasks => _repository.completedTasks;

  void toggleTask(String id) => _repository.toggleTask(id);

  @override
  Future<void> load() {
    return runLoad(
      () => _repository.loadTasks(),
      errorMessage: 'Gagal memuat daftar tugas.',
    );
  }

  @override
  void dispose() {
    _repository.removeListener(notifyListeners);
    super.dispose();
  }
}
