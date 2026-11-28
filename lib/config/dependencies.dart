import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../data/repositories/announcement_repository.dart';
import '../data/repositories/schedule_repository.dart';
import '../data/repositories/task_repository.dart';
import '../data/services/campus_service.dart';

/// Mendaftarkan service dan semua repository.
/// Urutan penting: service dulu, lalu repository yang memakainya.
Widget provideDependencies({required Widget child}) {
  return MultiProvider(
    providers: [
      Provider<CampusService>(create: (_) => CampusService()),
      Provider<ScheduleRepository>(
        create: (context) =>
            ScheduleRepository(context.read<CampusService>()),
      ),
      // TaskRepository adalah ChangeNotifier
      ChangeNotifierProvider<TaskRepository>(
        create: (context) =>
            TaskRepository(context.read<CampusService>()),
      ),
      Provider<AnnouncementRepository>(
        create: (context) =>
            AnnouncementRepository(context.read<CampusService>()),
      ),
    ],
    child: child,
  );
}
