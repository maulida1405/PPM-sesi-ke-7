import '../../domain/models/announcement.dart';
import '../services/campus_service.dart';

/// Repository pengumuman.
class AnnouncementRepository {
  final CampusService _service;

  AnnouncementRepository(this._service);

  /// Mengambil pengumuman, terbaru di atas.
  Future<List<Announcement>> getAnnouncements() async {
    final list = await _service.fetchAnnouncements();
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }
}
