import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/task_repository.dart';
import '../announcements/announcements_screen.dart';
import '../home/home_screen.dart';
import '../schedule/schedule_screen.dart';
import '../tasks/tasks_screen.dart';

/// Kerangka utama: 4 halaman dalam satu NavigationBar.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final taskRepository = context.read<TaskRepository>();

    return Scaffold(
      // IndexedStack menjaga state tiap tab saat berpindah
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          HomeScreen(),
          ScheduleScreen(),
          TasksScreen(),
          AnnouncementsScreen(),
        ],
      ),
      // ListenableBuilder: badge tab Tugas ikut berubah saat tugas dicentang
      bottomNavigationBar: ListenableBuilder(
        listenable: taskRepository,
        builder: (context, _) {
          final pending = taskRepository.pendingCount;
          return NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() => _selectedIndex = index);
            },
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Beranda',
              ),
              const NavigationDestination(
                icon: Icon(Icons.calendar_month_outlined),
                selectedIcon: Icon(Icons.calendar_month),
                label: 'Jadwal',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: pending > 0,
                  label: Text('$pending'),
                  child: const Icon(Icons.task_alt_outlined),
                ),
                selectedIcon: Badge(
                  isLabelVisible: pending > 0,
                  label: Text('$pending'),
                  child: const Icon(Icons.task_alt),
                ),
                label: 'Tugas',
              ),
              const NavigationDestination(
                icon: Icon(Icons.campaign_outlined),
                selectedIcon: Icon(Icons.campaign),
                label: 'Pengumuman',
              ),
            ],
          );
        },
      ),
    );
  }
}
