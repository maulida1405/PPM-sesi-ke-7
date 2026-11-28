
# NusaKampus

Aplikasi Flutter sederhana untuk jadwal kuliah, tugas, dan pengumuman kampus dengan arsitektur berlapis (View, ViewModel, Repository, Service).

**Nama:** Nadia Maulida
**NIM:** 2024040242
**Prodi/Kelas:** Teknik Informatika / TI24D

## Arsitektur

```
View (Screen)  ->  ViewModel  ->  Repository  ->  Service
```

- **Service** (`CampusService`): sumber data, disimulasikan dengan `Future.delayed()`.
- **Repository**: mengelola data. `TaskRepository` adalah `ChangeNotifier` agar Beranda dan badge tab Tugas ikut berubah.
- **ViewModel**: satu per halaman, berisi `isLoading`, `error`, dan `load()`.
- **View**: memakai `ListenableBuilder` untuk menampilkan state ViewModel.
- **Dependency**: didaftarkan di `config/dependencies.dart` dengan `MultiProvider`, diambil dengan `context.read()`.

## Fitur

- Beranda: kuliah hari ini dan tugas yang belum selesai
- Jadwal: jadwal per hari dengan `SegmentedButton` (Senin-Jumat)
- Tugas: `CheckboxListTile`, tugas yang dicentang pindah ke bagian Selesai
- Pengumuman: daftar pengumuman kampus

## Cara Menjalankan

```
flutter pub get
flutter run
flutter test
```

## Screenshot

| Beranda | Jadwal | Tugas | Pengumuman |
|---|---|---|---|
| ![Beranda](screenshots/beranda.png) | ![Jadwal](screenshots/jadwal.png) | ![Tugas](screenshots/tugas.png) | ![Pengumuman](screenshots/pengumuman.png) |

### Beranda sebelum dan sesudah tugas dicentang

| Sebelum | Sesudah |
|---|---|
| ![Sebelum](screenshots/beranda_sebelum.png) | ![Sesudah](screenshots/beranda_sesudah.png) |

### Hasil flutter test

![flutter test](screenshots/flutter_test.png)
