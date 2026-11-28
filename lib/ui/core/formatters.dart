const List<String> _dayNames = [
  'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu',
];

const List<String> _monthNames = [
  'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
  'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
];

/// 1 -> Senin ... 7 -> Minggu
String dayName(int weekday) => _dayNames[weekday - 1];

/// Contoh: 5 Des 2026
String formatDate(DateTime d) => '${d.day} ${_monthNames[d.month - 1]} ${d.year}';
