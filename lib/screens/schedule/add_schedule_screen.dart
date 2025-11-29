import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/schedule_provider.dart';
import '../../models/schedule.dart';

class AddScheduleScreen extends ConsumerStatefulWidget {
  const AddScheduleScreen({super.key});

  @override
  ConsumerState<AddScheduleScreen> createState() => _AddScheduleScreenState();
}

class _AddScheduleScreenState extends ConsumerState<AddScheduleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _matkulController = TextEditingController();
  final _jamMulaiController = TextEditingController();
  final _jamSelesaiController = TextEditingController();
  final _lokasiController = TextEditingController();
  final _dosenController = TextEditingController();
  Hari _hari = Hari.senin;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Jadwal'),
        actions: [
          TextButton(
            onPressed: _saveSchedule,
            child: const Text('Simpan'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _matkulController,
                decoration: const InputDecoration(
                  labelText: 'Nama Mata Kuliah',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Nama mata kuliah wajib diisi';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<Hari>(
                value: _hari,
                decoration: const InputDecoration(
                  labelText: 'Hari',
                  border: OutlineInputBorder(),
                ),
                items: Hari.values.map((hari) {
                  return DropdownMenuItem(
                    value: hari,
                    child: Text(_getDayName(hari)),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _hari = value!);
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _jamMulaiController,
                      decoration: const InputDecoration(
                        labelText: 'Jam Mulai',
                        border: OutlineInputBorder(),
                        hintText: '08:00',
                      ),
                      validator: (value) {
                        if (value?.isEmpty ?? true) return 'Jam mulai wajib diisi';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _jamSelesaiController,
                      decoration: const InputDecoration(
                        labelText: 'Jam Selesai',
                        border: OutlineInputBorder(),
                        hintText: '10:00',
                      ),
                      validator: (value) {
                        if (value?.isEmpty ?? true) return 'Jam selesai wajib diisi';
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _lokasiController,
                decoration: const InputDecoration(
                  labelText: 'Lokasi (Opsional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _dosenController,
                decoration: const InputDecoration(
                  labelText: 'Dosen (Opsional)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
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

  Future<void> _saveSchedule() async {
    if (!_formKey.currentState!.validate()) return;

    await ref.read(scheduleProvider.notifier).addSchedule(
      namaMatkul: _matkulController.text,
      hari: _hari,
      jamMulai: _jamMulaiController.text,
      jamSelesai: _jamSelesaiController.text,
      lokasi: _lokasiController.text.isEmpty ? null : _lokasiController.text,
      dosen: _dosenController.text.isEmpty ? null : _dosenController.text,
    );

    if (mounted) Navigator.pop(context);
  }
}