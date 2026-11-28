import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kampus/app.dart';
import 'package:nusa_kampus/config/dependencies.dart';

void main() {
  testWidgets('NusaKampus menampilkan NavigationBar dengan 4 tab', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(provideDependencies(child: const NusaKampusApp()));
    // Tunggu data contoh (Future.delayed) selesai dimuat
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Beranda'), findsWidgets);
    expect(find.text('Jadwal'), findsWidgets);
    expect(find.text('Tugas'), findsWidgets);
    expect(find.text('Pengumuman'), findsWidgets);
  });

  testWidgets('Tab Pengumuman menampilkan daftar pengumuman', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(provideDependencies(child: const NusaKampusApp()));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pengumuman'));
    await tester.pumpAndSettle();

    // Pengumuman terbaru tampil paling atas
    expect(find.text('Libur Akhir Tahun'), findsOneWidget);
  });
}
