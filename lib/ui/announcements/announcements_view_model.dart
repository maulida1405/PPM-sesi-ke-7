import '../../data/repositories/announcement_repository.dart';
import '../../domain/models/announcement.dart';
import '../core/loadable_view_model.dart';

/// ViewModel Pengumuman.
class AnnouncementsViewModel extends LoadableViewModel {
  final AnnouncementRepository _repository;

  AnnouncementsViewModel(this._repository);

  List<Announcement> _announcements = [];

  List<Announcement> get announcements => _announcements;

  @override
  Future<void> load() {
    return runLoad(
      () async {
        _announcements = await _repository.getAnnouncements();
      },
      errorMessage: 'Gagal memuat pengumuman.',
    );
  }
}
