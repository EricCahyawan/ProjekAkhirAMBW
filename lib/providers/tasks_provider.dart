import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/task.dart';
import '../services/local_storage_service.dart';

final tasksProvider = StateNotifierProvider<TasksNotifier, AsyncValue<List<Task>>>((ref) {
  return TasksNotifier();
});

class TasksNotifier extends StateNotifier<AsyncValue<List<Task>>> {
  TasksNotifier() : super(const AsyncValue.loading()) {
    _loadTasks();
  }

  final _uuid = const Uuid();

  Future<void> _loadTasks() async {
    try {
      final currentUser = LocalStorageService.users.get('currentUser');
      if (currentUser == null) {
        state = const AsyncValue.data([]);
        return;
      }

      final tasksData = LocalStorageService.tasks.values
          .where((task) => task['user_id'] == currentUser)
          .map((json) => Task.fromJson(Map<String, dynamic>.from(json)))
          .toList();
      
      tasksData.sort((a, b) => a.deadline.compareTo(b.deadline));
      state = AsyncValue.data(tasksData);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> addTask({
    required String judul,
    String? deskripsi,
    required DateTime deadline,
    required TaskPriority prioritas,
  }) async {
    final currentUser = LocalStorageService.users.get('currentUser');
    if (currentUser == null) return;

    try {
      final taskId = _uuid.v4();
      final task = Task(
        id: taskId,
        userId: currentUser,
        judul: judul,
        deskripsi: deskripsi,
        deadline: deadline,
        prioritas: prioritas,
        status: TaskStatus.pending,
        createdAt: DateTime.now(),
      );

      await LocalStorageService.tasks.put(taskId, task.toJson());
      await _loadTasks();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> updateTaskStatus(String taskId, TaskStatus status) async {
    try {
      final taskData = LocalStorageService.tasks.get(taskId);
      if (taskData != null) {
        final updatedTask = Map<String, dynamic>.from(taskData);
        updatedTask['status'] = status.name;
        await LocalStorageService.tasks.put(taskId, updatedTask);
        await _loadTasks();
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      await LocalStorageService.tasks.delete(taskId);
      await _loadTasks();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}