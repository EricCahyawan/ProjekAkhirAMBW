// KONFIGURASI SUPABASE - SUDAH DIKONFIGURASI
// Project: Student Productivity App

import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  // URL project Supabase Anda
  static const String supabaseUrl = 'https://mqxxpjozuvfncuwsfiwg.supabase.co';

  // Anon key dari project Supabase Anda
  static const String supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1xeHhwam96dXZmbmN1d3NmaXdnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQ4NzI4MjIsImV4cCI6MjA4MDQ0ODgyMn0.waOjorpJx3P067ErXFvXAlCjRWpd5o-J5zz0zBeDn6k';

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}

// STATUS: ✅ SUDAH DIKONFIGURASI
// LANGKAH SELANJUTNYA:
// 1. Jalankan script supabase_setup.sql di SQL Editor Supabase
// 2. Test aplikasi dengan flutter run
