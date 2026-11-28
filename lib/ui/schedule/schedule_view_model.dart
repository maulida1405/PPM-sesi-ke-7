import '../../data/repositories/schedule_repository.dart';
import '../../domain/models/course.dart';
import '../core/loadable_view_model.dart';

/// ViewModel Jadwal: jadwal per hari (Senin - Jumat).
class ScheduleViewModel extends LoadableViewModel {
  final ScheduleRepository _repository;

  ScheduleViewModel(this._repository) {
    final today = DateTime.now().weekday;
    _selectedDay = (today >= 1 && today <= 5) ? today : 1;
  }

  int _selectedDay = 1;

  int get selectedDay => _selectedDay;

  List<Course> get coursesForSelectedDay =>
      _repository.coursesForDay(_selectedDay);

  void selectDay(int day) {
    _selectedDay = day;
    notifyListeners();
  }

  @override
  Future<void> load() {
    return runLoad(
      () => _repository.loadCourses(),
      errorMessage: 'Gagal memuat jadwal kuliah.',
    );
  }
}
