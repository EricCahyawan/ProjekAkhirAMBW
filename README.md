# Student Productivity App

Aplikasi manajemen produktivitas mahasiswa berbasis Flutter dengan backend Supabase yang mendukung fitur real-time sync dan offline mode.

## 🌟 Fitur Utama

### 1. Autentikasi & Profil Mahasiswa
- Registrasi dan login dengan email/password
- Profil mahasiswa dengan data jurusan
- Logout dan manajemen session

### 2. Manajemen Jadwal Kuliah
- Tambah, edit, hapus jadwal kuliah
- Tampilan mingguan berdasarkan hari
- Info mata kuliah, waktu, lokasi, dan dosen

### 3. Manajemen Tugas dan Deadline
- Buat tugas dengan prioritas (Low, Medium, High)
- Set deadline dan deskripsi tugas
- Tandai tugas selesai/belum selesai
- Filter berdasarkan status

### 4. Pelacak Habit Produktivitas
- Buat habit harian/mingguan
- Track progress dengan target
- Visual progress bar
- Increment/decrement progress

### 5. Dashboard Harian
- Ringkasan tugas pending
- Habit yang sudah tercapai
- Jadwal kuliah berikutnya

## 🛠️ Teknologi

- **Frontend**: Flutter 3.x
- **Backend**: Supabase (PostgreSQL + Auth + Storage + Realtime)
- **State Management**: Riverpod
- **Local Storage**: Hive (untuk caching offline)
- **Database**: PostgreSQL dengan Row Level Security

## 📱 Setup Proyek

### 1. Prerequisites
- Flutter SDK 3.0+
- Dart SDK
- Akun Supabase

### 2. Setup Supabase
1. Buat project baru di [Supabase](https://supabase.com)
2. Jalankan script SQL dari file `supabase_setup.sql` di SQL Editor
3. Copy URL dan Anon Key dari Settings > API

### 3. Konfigurasi Flutter
1. Clone repository ini
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Update file `lib/services/supabase_service.dart`:
   ```dart
   static const String supabaseUrl = 'YOUR_SUPABASE_URL';
   static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';
   ```

### 4. Jalankan Aplikasi
```bash
flutter run
```

## 📊 Struktur Database

### Tables:
- `profiles` - Data profil user
- `tasks` - Manajemen tugas
- `schedule` - Jadwal kuliah
- `habits` - Pelacak habit

### Row Level Security:
Setiap tabel dilindungi dengan RLS policy yang memastikan user hanya bisa mengakses data mereka sendiri.

## 🔄 Alur Aplikasi

1. **Welcome Screen** → Login/Register
2. **Dashboard** → Ringkasan harian
3. **Bottom Navigation**:
   - Home (Dashboard)
   - Habit (Pelacak habit)
   - Jadwal (Jadwal kuliah)
   - Tugas (Manajemen tugas)
   - Profil (Pengaturan user)

## 🚀 Fitur Mendatang

- [ ] Notifikasi push untuk reminder
- [ ] Statistik dan analisis produktivitas
- [ ] Export data ke PDF
- [ ] Sinkronisasi offline-online
- [ ] Dark/Light theme
- [ ] Backup & restore data

## 📝 Catatan Pengembangan

Aplikasi ini dibangun sebagai proyek akhir/skripsi dengan fokus pada:
- Arsitektur yang scalable
- Real-time synchronization
- User experience yang intuitif
- Security best practices

## 🤝 Kontribusi

Silakan buat issue atau pull request untuk perbaikan dan penambahan fitur.

## 📄 Lisensi

MIT License - Lihat file LICENSE untuk detail lengkap.