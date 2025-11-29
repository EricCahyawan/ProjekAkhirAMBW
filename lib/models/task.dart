enum TaskPriority { low, medium, high }
enum TaskStatus { pending, inProgress, done }

class Task {
  final String id;
  final String userId;
  final String judul;
  final String? deskripsi;
  final DateTime deadline;
  final TaskPriority prioritas;
  final TaskStatus status;
  final DateTime createdAt;

  Task({
    required this.id,
    required this.userId,
    required this.judul,
    this.deskripsi,
    required this.deadline,
    required this.prioritas,
    required this.status,
    required this.createdAt,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      userId: json['user_id'],
      judul: json['judul'],
      deskripsi: json['deskripsi'],
      deadline: DateTime.parse(json['deadline']),
      prioritas: TaskPriority.values.firstWhere(
        (e) => e.name == json['prioritas'],
      ),
      status: TaskStatus.values.firstWhere(
        (e) => e.name == json['status'],
      ),
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'judul': judul,
      'deskripsi': deskripsi,
      'deadline': deadline.toIso8601String(),
      'prioritas': prioritas.name,
      'status': status.name,
      'created_at': createdAt.toIso8601String(),
    };
  }
}