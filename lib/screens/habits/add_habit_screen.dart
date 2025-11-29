import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/habits_provider.dart';
import '../../models/habit.dart';

class AddHabitScreen extends ConsumerStatefulWidget {
  const AddHabitScreen({super.key});

  @override
  ConsumerState<AddHabitScreen> createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends ConsumerState<AddHabitScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _waktuController = TextEditingController();
  final _targetController = TextEditingController(text: '1');
  HabitFrequency _frekuensi = HabitFrequency.daily;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Habit'),
        actions: [
          TextButton(
            onPressed: _saveHabit,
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
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Habit',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Nama habit wajib diisi';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<HabitFrequency>(
                value: _frekuensi,
                decoration: const InputDecoration(
                  labelText: 'Frekuensi',
                  border: OutlineInputBorder(),
                ),
                items: HabitFrequency.values.map((freq) {
                  return DropdownMenuItem(
                    value: freq,
                    child: Text(freq.name == 'daily' ? 'Harian' : 'Mingguan'),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _frekuensi = value!);
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _waktuController,
                decoration: const InputDecoration(
                  labelText: 'Waktu (Opsional)',
                  border: OutlineInputBorder(),
                  hintText: 'Contoh: 07:00 atau Pagi',
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _targetController,
                decoration: const InputDecoration(
                  labelText: 'Target',
                  border: OutlineInputBorder(),
                  hintText: 'Berapa kali per hari/minggu',
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Target wajib diisi';
                  final target = int.tryParse(value!);
                  if (target == null || target <= 0) return 'Target harus angka positif';
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveHabit() async {
    if (!_formKey.currentState!.validate()) return;

    await ref.read(habitsProvider.notifier).addHabit(
      namaHabit: _namaController.text,
      frekuensi: _frekuensi,
      waktu: _waktuController.text.isEmpty ? null : _waktuController.text,
      target: int.parse(_targetController.text),
    );

    if (mounted) Navigator.pop(context);
  }
}