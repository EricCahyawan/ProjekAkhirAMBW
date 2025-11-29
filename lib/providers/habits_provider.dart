import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/habit.dart';
import '../services/local_storage_service.dart';

final habitsProvider = StateNotifierProvider<HabitsNotifier, AsyncValue<List<Habit>>>((ref) {
  return HabitsNotifier();
});

class HabitsNotifier extends StateNotifier<AsyncValue<List<Habit>>> {
  HabitsNotifier() : super(const AsyncValue.loading()) {
    _loadHabits();
  }

  final _uuid = const Uuid();

  Future<void> _loadHabits() async {
    try {
      final currentUser = LocalStorageService.users.get('currentUser');
      if (currentUser == null) {
        state = const AsyncValue.data([]);
        return;
      }

      final habitsData = LocalStorageService.habits.values
          .where((habit) => habit['user_id'] == currentUser)
          .map((json) => Habit.fromJson(Map<String, dynamic>.from(json)))
          .toList();
      
      state = AsyncValue.data(habitsData);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> addHabit({
    required String namaHabit,
    required HabitFrequency frekuensi,
    String? waktu,
    required int target,
  }) async {
    final currentUser = LocalStorageService.users.get('currentUser');
    if (currentUser == null) return;

    try {
      final habitId = _uuid.v4();
      final habit = Habit(
        id: habitId,
        userId: currentUser,
        namaHabit: namaHabit,
        frekuensi: frekuensi,
        waktu: waktu,
        progress: 0,
        target: target,
        tanggal: DateTime.now(),
        createdAt: DateTime.now(),
      );

      await LocalStorageService.habits.put(habitId, habit.toJson());
      await _loadHabits();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> updateProgress(String habitId, int progress) async {
    try {
      final habitData = LocalStorageService.habits.get(habitId);
      if (habitData != null) {
        final updatedHabit = Map<String, dynamic>.from(habitData);
        updatedHabit['progress'] = progress;
        await LocalStorageService.habits.put(habitId, updatedHabit);
        await _loadHabits();
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}