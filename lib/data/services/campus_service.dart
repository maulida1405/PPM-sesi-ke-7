import '../../domain/models/announcement.dart';
import '../../domain/models/course.dart';
import '../../domain/models/task.dart';

/// Service: sumber data mentah. Di sini server disimulasikan dengan
/// Future.delayed() dan data contoh berbentuk JSON.
class CampusService {
  final Duration delay;

  CampusService({this.delay = const Duration(milliseconds: 800)});

  Future<List<Course>> fetchCourses() async {
    await Future.delayed(delay);
    return _courseJson.map(Course.fromJson).toList();
  }

  Future<List<Task>> fetchTasks() async {
    await Future.delayed(delay);
    return _taskJson.map(Task.fromJson).toList();
  }

  Future<List<Announcement>> fetchAnnouncements() async {
    await Future.delayed(delay);
    return _announcementJson.map(Announcement.fromJson).toList();
  }

  // ---------------- Data contoh ----------------

  static const List<Map<String, dynamic>> _courseJson = [
    {
      'id': 'c1',
      'name': 'Pemrograman Perangkat Mobile',
      'lecturer': 'Nugraha, M.Kom',
      'room': 'Lab Komputer 2',
      'day': 1,
      'startTime': '08:00',
      'endTime': '09:40',
    },
    {
      'id': 'c2',
      'name': 'Basis Data',
      'lecturer': 'Maya Lestari, M.Kom',
      'room': 'Ruang 301',
      'day': 1,
      'startTime': '10:00',
      'endTime': '11:40',
    },
    {
      'id': 'c3',
      'name': 'Jaringan Komputer',
      'lecturer': 'Budi Santoso, M.T.',
      'room': 'Lab Jaringan',
      'day': 2,
      'startTime': '08:00',
      'endTime': '09:40',
    },
    {
      'id': 'c4',
      'name': 'Rekayasa Perangkat Lunak',
      'lecturer': 'Andi Pratama, M.Kom',
      'room': 'Ruang 205',
      'day': 2,
      'startTime': '13:00',
      'endTime': '14:40',
    },
    {
      'id': 'c5',
      'name': 'Kecerdasan Buatan',
      'lecturer': 'Dr. Rina Kartika',
      'room': 'Ruang 302',
      'day': 3,
      'startTime': '09:00',
      'endTime': '10:40',
    },
    {
      'id': 'c6',
      'name': 'Praktikum Perangkat Mobile',
      'lecturer': 'Yulhan Wahyudin, M.Kom',
      'room': 'Lab Komputer 2',
      'day': 3,
      'startTime': '13:00',
      'endTime': '14:40',
    },
    {
      'id': 'c7',
      'name': 'Interaksi Manusia dan Komputer',
      'lecturer': 'Sinta Dewi, M.Kom',
      'room': 'Ruang 204',
      'day': 4,
      'startTime': '08:00',
      'endTime': '09:40',
    },
    {
      'id': 'c8',
      'name': 'Etika Profesi',
      'lecturer': 'Dewi Anggraini, M.Kom',
      'room': 'Ruang 101',
      'day': 5,
      'startTime': '08:00',
      'endTime': '09:40',
    },
    {
      'id': 'c9',
      'name': 'Keamanan Informasi',
      'lecturer': 'Rudi Hartono, M.Kom',
      'room': 'Lab Jaringan',
      'day': 5,
      'startTime': '10:00',
      'endTime': '11:40',
    },
  ];

  static const List<Map<String, dynamic>> _taskJson = [
    {
      'id': 't1',
      'title': 'Laporan Praktikum Flutter Sesi 7',
      'courseName': 'Pemrograman Perangkat Mobile',
      'dueDate': '2026-12-05',
      'isDone': false,
    },
    {
      'id': 't2',
      'title': 'Rancangan ERD Sistem Perpustakaan',
      'courseName': 'Basis Data',
      'dueDate': '2026-12-07',
      'isDone': false,
    },
    {
      'id': 't3',
      'title': 'Konfigurasi VLAN pada Packet Tracer',
      'courseName': 'Jaringan Komputer',
      'dueDate': '2026-12-09',
      'isDone': false,
    },
    {
      'id': 't4',
      'title': 'Makalah Kode Etik Profesi TI',
      'courseName': 'Etika Profesi',
      'dueDate': '2026-12-12',
      'isDone': false,
    },
    {
      'id': 't5',
      'title': 'Rangkuman Bab Machine Learning',
      'courseName': 'Kecerdasan Buatan',
      'dueDate': '2026-12-14',
      'isDone': true,
    },
  ];

  static const List<Map<String, dynamic>> _announcementJson = [
    {
      'id': 'a1',
      'title': 'Jadwal UAS Semester Ganjil',
      'content':
          'UAS semester ganjil dimulai 5 Januari 2027. Jadwal lengkap dapat '
              'dilihat di portal akademik.',
      'author': 'Bagian Akademik',
      'date': '2026-11-25',
    },
    {
      'id': 'a2',
      'title': 'Pendaftaran Seminar NusaEvent Hub',
      'content':
          'Pendaftaran seminar AI, Mobile, IoT, dan Cybersecurity sudah '
              'dibuka. Kuota terbatas.',
      'author': 'Himpunan Mahasiswa TI',
      'date': '2026-11-26',
    },
    {
      'id': 'a3',
      'title': 'Perpanjangan Jam Layanan Perpustakaan',
      'content':
          'Selama masa ujian, perpustakaan buka hingga pukul 20.00 setiap '
              'hari kerja.',
      'author': 'Perpustakaan',
      'date': '2026-11-27',
    },
    {
      'id': 'a4',
      'title': 'Libur Akhir Tahun',
      'content':
          'Kegiatan perkuliahan diliburkan pada 24 Desember 2026 sampai '
              '1 Januari 2027.',
      'author': 'Rektorat',
      'date': '2026-11-28',
    },
  ];
}
