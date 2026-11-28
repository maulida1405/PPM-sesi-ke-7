import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kampus/data/repositories/announcement_repository.dart';
import 'package:nusa_kampus/data/services/campus_service.dart';
import 'package:nusa_kampus/domain/models/announcement.dart';
import 'package:nusa_kampus/ui/announcements/announcements_view_model.dart';

/// Service palsu yang selalu gagal, untuk menguji state error.
class _FailingService extends CampusService {
  @override
  Future<List<Announcement>> fetchAnnouncements() async {
    throw Exception('gagal');
  }
}

void main() {
  test('state awal: tidak loading, tanpa error, daftar kosong', () {
    final viewModel = AnnouncementsViewModel(
      AnnouncementRepository(CampusService(delay: Duration.zero)),
    );

    expect(viewModel.isLoading, false);
    expect(viewModel.error, isNull);
    expect(viewModel.announcements, isEmpty);
  });

  test('load() berhasil mengisi daftar pengumuman', () async {
    final viewModel = AnnouncementsViewModel(
      AnnouncementRepository(CampusService(delay: Duration.zero)),
    );

    final future = viewModel.load();
    expect(viewModel.isLoading, true); // sedang memuat

    await future;

    expect(viewModel.isLoading, false);
    expect(viewModel.error, isNull);
    expect(viewModel.announcements, isNotEmpty);
  });

  test('load() gagal mengisi pesan error', () async {
    final viewModel = AnnouncementsViewModel(
      AnnouncementRepository(_FailingService()),
    );

    await viewModel.load();

    expect(viewModel.isLoading, false);
    expect(viewModel.error, isNotNull);
    expect(viewModel.announcements, isEmpty);
  });
}
