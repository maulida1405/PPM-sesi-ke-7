import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kampus/data/repositories/task_repository.dart';
import 'package:nusa_kampus/data/services/campus_service.dart';

void main() {
  test('toggleTask memindahkan tugas ke selesai dan mengubah pendingCount',
      () async {
    final repository = TaskRepository(
      CampusService(delay: Duration.zero),
    );
    await repository.loadTasks();

    final before = repository.pendingCount;
    final id = repository.pendingTasks.first.id;

    repository.toggleTask(id);

    expect(repository.pendingCount, before - 1);
    expect(
      repository.completedTasks.any((task) => task.id == id),
      true,
    );
  });
}
