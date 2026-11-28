import '../../data/repositories/schedule_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../../domain/models/course.dart';
import '../../domain/models/task.dart';
import '../core/loadable_view_model.dart';

/// ViewModel Beranda: menggabungkan data jadwal dan tugas.
class HomeViewModel extends LoadableViewModel {
  final ScheduleRepository _scheduleRepository;
  final TaskRepository _taskRepository;

  HomeViewModel(this._scheduleRepository, this._taskRepository) {
    // Beranda ikut berubah saat tugas dicentang di tab Tugas
    _taskRepository.addListener(notifyListeners);
  }

  /// Untuk uji coba di akhir pekan: isi 1-5 agar ada jadwal tampil.
  /// Kembalikan ke null setelah selesai.
  static const int? debugWeekday = null;

  int get weekday => debugWeekday ?? DateTime.now().weekday;

  List<Course> get todayCourses => _scheduleRepository.coursesForDay(weekday);

  List<Task> get pendingTasks => _taskRepository.pendingTasks;

  @override
  Future<void> load() {
    return runLoad(
      () async {
        await Future.wait([
          _scheduleRepository.loadCourses(),
          _taskRepository.loadTasks(),
        ]);
      },
      errorMessage: 'Gagal memuat data beranda.',
    );
  }

  @override
  void dispose() {
    _taskRepository.removeListener(notifyListeners);
    super.dispose();
  }
}
