// CONTOH KONFIGURASI SUPABASE
// Copy file ini ke supabase_service.dart dan ganti dengan data project Anda

import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  // 1. Ganti dengan URL project Supabase Anda
  // Dapat ditemukan di: Settings > API > Project URL
  // Format: https://[project-ref].supabase.co
  static const String supabaseUrl = 'https://abcdefghijklmnop.supabase.co';
  
  // 2. Ganti dengan anon key dari project Supabase Anda  
  // Dapat ditemukan di: Settings > API > Project API keys > anon public
  // Key yang panjang dimulai dengan "eyJ..."
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFiY2RlZmdoaWprbG1ub3AiLCJyb2xlIjoiYW5vbiIsImlhdCI6MTYzNjU0ODgxMCwiZXhwIjoxOTUyMTI0ODEwfQ.example-signature-here';
  
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }
  
  static SupabaseClient get client => Supabase.instance.client;
}

// LANGKAH SETUP:
// 1. Buat project di supabase.com
// 2. Jalankan script supabase_setup.sql di SQL Editor
// 3. Copy URL dan anon key dari Settings > API
// 4. Ganti nilai supabaseUrl dan supabaseAnonKey di atas
// 5. Hapus file ini setelah selesai setup