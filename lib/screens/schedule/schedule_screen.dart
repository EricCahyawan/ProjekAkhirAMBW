import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/schedule_provider.dart';
import '../../models/schedule.dart';
import 'add_schedule_screen.dart';

class ScheduleScreen extends ConsumerWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final schedulesAsync = ref.watch(scheduleProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jadwal Kuliah'),
        automaticallyImplyLeading: false,
      ),
      body: schedulesAsync.when(
        data: (schedules) {
          if (schedules.isEmpty) {
            return const Center(
              child: Text('Belum ada jadwal'),
            );
          }

          // Group schedules by day and sort by time
          final groupedSchedules = <Hari, List<Schedule>>{};
          for (final schedule in schedules) {
            groupedSchedules.putIfAbsent(schedule.hari, () => []).add(schedule);
          }
          
          // Sort each day's schedules by jam_mulai
          for (final daySchedules in groupedSchedules.values) {
            daySchedules.sort((a, b) => a.jamMulai.compareTo(b.jamMulai));
          }

          return ListView.builder(
            itemCount: Hari.values.length,
            itemBuilder: (context, index) {
              final hari = Hari.values[index];
              final daySchedules = groupedSchedules[hari] ?? [];
              
              return ExpansionTile(
                title: Text(_getDayName(hari)),
                subtitle: Text('${daySchedules.length} mata kuliah'),
                children: daySchedules.map((schedule) {
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: ListTile(
                      title: Text(schedule.namaMatkul),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${schedule.jamMulai} - ${schedule.jamSelesai}'),
                          if (schedule.lokasi != null) Text('Lokasi: ${schedule.lokasi}'),
                          if (schedule.dosen != null) Text('Dosen: ${schedule.dosen}'),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          ref.read(scheduleProvider.notifier).deleteSchedule(schedule.id);
                        },
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddScheduleScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  String _getDayName(Hari hari) {
    switch (hari) {
      case Hari.senin:
        return 'Senin';
      case Hari.selasa:
        return 'Selasa';
      case Hari.rabu:
        return 'Rabu';
      case Hari.kamis:
        return 'Kamis';
      case Hari.jumat:
        return 'Jumat';
      case Hari.sabtu:
        return 'Sabtu';
      case Hari.minggu:
        return 'Minggu';
    }
  }
}