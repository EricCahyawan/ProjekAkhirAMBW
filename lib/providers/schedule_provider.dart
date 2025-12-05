import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/schedule.dart';
import '../services/local_storage_service.dart';

final scheduleProvider = StateNotifierProvider<ScheduleNotifier, AsyncValue<List<Schedule>>>((ref) {
  return ScheduleNotifier();
});

class ScheduleNotifier extends StateNotifier<AsyncValue<List<Schedule>>> {
  ScheduleNotifier() : super(const AsyncValue.loading()) {
    _loadSchedules();
  }

  final _uuid = const Uuid();

  Future<void> _loadSchedules() async {
    try {
      final currentUser = LocalStorageService.users.get('currentUser');
      if (currentUser == null) {
        state = const AsyncValue.data([]);
        return;
      }

      final schedulesData = LocalStorageService.schedules.values
          .where((schedule) => schedule['user_id'] == currentUser)
          .map((json) => Schedule.fromJson(Map<String, dynamic>.from(json)))
          .toList();
      
      state = AsyncValue.data(schedulesData);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> addSchedule({
    required String namaMatkul,
    required Hari hari,
    required String jamMulai,
    required String jamSelesai,
    String? lokasi,
    String? dosen,
  }) async {
    final currentUser = LocalStorageService.users.get('currentUser');
    if (currentUser == null) return;

    try {
      final scheduleId = _uuid.v4();
      final schedule = Schedule(
        id: scheduleId,
        userId: currentUser,
        namaMatkul: namaMatkul,
        hari: hari,
        jamMulai: jamMulai,
        jamSelesai: jamSelesai,
        lokasi: lokasi,
        dosen: dosen,
        createdAt: DateTime.now(),
      );

      await LocalStorageService.schedules.put(scheduleId, schedule.toJson());
      await _loadSchedules();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> deleteSchedule(String scheduleId) async {
    try {
      await LocalStorageService.schedules.delete(scheduleId);
      await _loadSchedules();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}