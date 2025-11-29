enum Hari { senin, selasa, rabu, kamis, jumat, sabtu, minggu }

class Schedule {
  final String id;
  final String userId;
  final String namaMatkul;
  final Hari hari;
  final String jamMulai;
  final String jamSelesai;
  final String? lokasi;
  final String? dosen;
  final DateTime createdAt;

  Schedule({
    required this.id,
    required this.userId,
    required this.namaMatkul,
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
    this.lokasi,
    this.dosen,
    required this.createdAt,
  });

  factory Schedule.fromJson(Map<String, dynamic> json) {
    return Schedule(
      id: json['id'],
      userId: json['user_id'],
      namaMatkul: json['nama_matkul'],
      hari: Hari.values.firstWhere((e) => e.name == json['hari']),
      jamMulai: json['jam_mulai'],
      jamSelesai: json['jam_selesai'],
      lokasi: json['lokasi'],
      dosen: json['dosen'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'nama_matkul': namaMatkul,
      'hari': hari.name,
      'jam_mulai': jamMulai,
      'jam_selesai': jamSelesai,
      'lokasi': lokasi,
      'dosen': dosen,
      'created_at': createdAt.toIso8601String(),
    };
  }
}