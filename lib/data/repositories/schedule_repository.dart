import '../../domain/models/course.dart';
import '../services/campus_service.dart';

/// Repository jadwal kuliah: sumber kebenaran data jadwal.
class ScheduleRepository {
  final CampusService _service;

  ScheduleRepository(this._service);

  List<Course> _courses = [];
  Future<void>? _loading;

  List<Course> get courses => List.unmodifiable(_courses);

  /// Memuat jadwal sekali saja (hasil disimpan sebagai cache).
  Future<void> loadCourses() => _loading ??= _fetchCourses();

  Future<void> _fetchCourses() async {
    try {
      _courses = await _service.fetchCourses();
    } catch (_) {
      _loading = null; // supaya bisa dicoba lagi
      rethrow;
    }
  }

  /// Jadwal pada hari tertentu (1 = Senin ... 5 = Jumat), urut jam mulai.
  List<Course> coursesForDay(int weekday) {
    final result = _courses.where((c) => c.day == weekday).toList();
    result.sort((a, b) => a.startTime.compareTo(b.startTime));
    return result;
  }
}
