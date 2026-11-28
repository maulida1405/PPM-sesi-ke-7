import 'package:flutter/material.dart';

import 'app.dart';
import 'config/dependencies.dart';

void main() {
  // Semua service dan repository didaftarkan di config/dependencies.dart
  runApp(provideDependencies(child: const NusaKampusApp()));
}
