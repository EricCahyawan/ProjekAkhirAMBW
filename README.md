# Student Productivity App

Aplikasi pengelolaan jadwal kuliah, tugas, dan analisis produktivitas mahasiswa berbasis Flutter dengan backend Supabase.

## 🌟 Fitur Utama

### 1. Autentikasi & Profil Mahasiswa
- Registrasi dan login dengan email/password
- Profil mahasiswa dengan data jurusan
- Logout dan manajemen session
- Dark/Light mode toggle

### 2. Manajemen Jadwal Kuliah
- Tambah, edit, hapus jadwal kuliah
- Tampilan berdasarkan hari dalam seminggu
- Info mata kuliah, waktu, lokasi, dan dosen
- Ringkasan jadwal di dashboard

### 3. Manajemen Tugas dan Deadline
- Buat tugas dengan prioritas (Low, Medium, High)
- Set deadline dan deskripsi tugas
- Tandai tugas selesai/belum selesai
- Filter berdasarkan status
- Tracking tugas pending di dashboard

### 4. Dashboard Produktivitas
- Ringkasan tugas pending
- Jadwal kuliah berikutnya
- Analisis produktivitas sederhana

### 5. PWA Support
- **Installable** sebagai PWA
- **Responsive design** untuk semua device
- **Offline mode** dengan local storage

## 🛠️ Teknologi

- **Frontend**: Flutter 3.x
- **Backend**: Supabase (PostgreSQL + Auth)
- **State Management**: Riverpod
- **Local Storage**: Hive + SharedPreferences
- **Database**: PostgreSQL dengan Row Level Security
- **PWA**: Web App Manifest
- **UI**: Material Design 3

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
# Development mode
flutter run

# Web mode
flutter run -d chrome

# Build untuk production
flutter build apk --release  # Android
flutter build web --release  # Web PWA
```

## 📊 Struktur Database

### Tables:
- `profiles` - Data profil user
- `tasks` - Manajemen tugas
- `schedule` - Jadwal kuliah

### Row Level Security:
Setiap tabel dilindungi dengan RLS policy yang memastikan user hanya bisa mengakses data mereka sendiri.

## 🔄 Alur Aplikasi

1. **Welcome Screen** → Login/Register
2. **Dashboard** → Ringkasan produktivitas
3. **Bottom Navigation**:
   - Home (Dashboard)
   - Jadwal (Jadwal kuliah)
   - Tugas (Manajemen tugas)
   - Profil (Pengaturan user)

## 🚀 Fitur Mendatang

- [x] Dark/Light theme ✅
- [x] Offline-first approach ✅
- [ ] Analisis produktivitas lanjutan
- [ ] Export jadwal ke PDF
- [ ] Reminder notifications
- [ ] Calendar integration

## 📝 Catatan Pengembangan

Aplikasi ini dibangun sebagai proyek akhir dengan fokus pada:
- **3 fitur inti**: Autentikasi, Jadwal Kuliah, Manajemen Tugas
- **Simplicity over complexity**
- **Clean architecture** yang mudah dipahami
- **User experience yang intuitif**
- **Offline-first approach** dengan local storage
- **Multi-platform support** (Android, Web)

## 📋 Kesesuaian Materi Kuliah

Proyek ini mengimplementasikan **materi perkuliahan yang esensial**:
- ✅ PWA (Web App Manifest)
- ✅ Flutter (Widgets, Layout, Navigation, State Management)
- ✅ Supabase (Auth, Database CRUD, RLS)
- ✅ Local Storage (Hive, SharedPreferences)
- ✅ Basic Theming
- ✅ Multi-platform Deployment

**Fokus pada 3 fitur utama** yang benar-benar dibutuhkan mahasiswa.

Lihat [COURSE_COMPLIANCE.md](COURSE_COMPLIANCE.md) untuk detail lengkap.

## 🔧 Build & Deployment

Lihat [build_scripts.md](build_scripts.md) untuk panduan lengkap build dan deployment ke berbagai platform.

## 🤝 Kontribusi

Silakan buat issue atau pull request untuk perbaikan dan penambahan fitur.

## 📄 Lisensi

MIT License - Lihat file LICENSE untuk detail lengkap.