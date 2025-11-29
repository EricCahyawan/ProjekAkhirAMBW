# Setup Supabase untuk Student Productivity App

## Langkah 1: Buat Project Supabase

1. Buka [supabase.com](https://supabase.com)
2. Klik "Start your project" atau "New Project"
3. Login dengan GitHub/Google
4. Buat organization baru (jika belum ada)
5. Klik "New Project"
6. Isi:
   - Name: `student-productivity-app`
   - Database Password: (buat password yang kuat)
   - Region: Southeast Asia (Singapore) - untuk Indonesia
7. Klik "Create new project"
8. Tunggu 2-3 menit hingga project selesai dibuat

## Langkah 2: Setup Database

1. Di dashboard Supabase, klik tab "SQL Editor"
2. Klik "New Query"
3. Copy seluruh isi file `supabase_setup.sql` dan paste ke editor
4. Klik "Run" untuk menjalankan script
5. Pastikan semua tabel berhasil dibuat (profiles, tasks, schedule, habits)

## Langkah 3: Ambil API Keys

1. Klik tab "Settings" di sidebar
2. Klik "API" 
3. Copy:
   - **Project URL** (contoh: https://abcdefgh.supabase.co)
   - **anon public** key (key yang panjang dimulai dengan eyJ...)

## Langkah 4: Update Konfigurasi Flutter

1. Buka file `lib/services/supabase_service.dart`
2. Ganti:
   ```dart
   static const String supabaseUrl = 'https://your-project-ref.supabase.co';
   static const String supabaseAnonKey = 'your-anon-key-here';
   ```
   
   Dengan URL dan key yang sudah dicopy dari Supabase

## Langkah 5: Test Koneksi

1. Jalankan `flutter run -d chrome`
2. Coba register user baru
3. Cek di Supabase Dashboard > Authentication > Users
4. User baru harus muncul di list

## Troubleshooting

### Error 404
- Pastikan URL Supabase benar dan tidak ada typo
- Pastikan project Supabase sudah selesai dibuat (tidak loading)

### Error 401/403
- Pastikan anon key benar
- Cek RLS policies sudah dijalankan dari script SQL

### Error saat register
- Cek di Supabase Dashboard > Authentication > Settings
- Pastikan "Enable email confirmations" dimatikan untuk testing
- Atau aktifkan dan cek email konfirmasi

## Verifikasi Setup

Jika setup berhasil:
1. User bisa register dan login
2. Data tersimpan di tabel `profiles`
3. Bisa menambah tugas, jadwal, dan habit
4. Data real-time sync antar tab browser