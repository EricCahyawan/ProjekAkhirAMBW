enum HabitFrequency { daily, weekly }

class Habit {
  final String id;
  final String userId;
  final String namaHabit;
  final HabitFrequency frekuensi;
  final String? waktu;
  final int progress;
  final int target;
  final DateTime tanggal;
  final DateTime createdAt;

  Habit({
    required this.id,
    required this.userId,
    required this.namaHabit,
    required this.frekuensi,
    this.waktu,
    required this.progress,
    required this.target,
    required this.tanggal,
    required this.createdAt,
  });

  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['id'],
      userId: json['user_id'],
      namaHabit: json['nama_habit'],
      frekuensi: HabitFrequency.values.firstWhere(
        (e) => e.name == json['frekuensi'],
      ),
      waktu: json['waktu'],
      progress: json['progress'],
      target: json['target'],
      tanggal: DateTime.parse(json['tanggal']),
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'nama_habit': namaHabit,
      'frekuensi': frekuensi.name,
      'waktu': waktu,
      'progress': progress,
      'target': target,
      'tanggal': tanggal.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }
}