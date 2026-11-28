import 'package:flutter/foundation.dart';

/// Dasar semua ViewModel: menyediakan isLoading, error, dan load().
abstract class LoadableViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  bool _disposed = false;

  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Setiap ViewModel mengisi cara memuat datanya sendiri.
  Future<void> load();

  /// Menjalankan proses muat: isLoading -> hasil atau error.
  @protected
  Future<void> runLoad(
    Future<void> Function() action, {
    required String errorMessage,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await action();
    } catch (_) {
      _error = errorMessage;
    }
    _isLoading = false;
    notifyListeners();
  }

  // Mencegah error jika proses selesai setelah layar ditutup
  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
