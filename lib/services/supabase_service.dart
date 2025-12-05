import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  // DEMO MODE - Ganti dengan konfigurasi dari supabase_config.dart
  static const bool isDemoMode = true;
  
  // Ganti dengan URL dan Key dari project Supabase Anda
  static const String supabaseUrl = 'https://your-project.supabase.co';
  static const String supabaseAnonKey = 'your-anon-key';
  
  static Future<void> initialize() async {
    if (!isDemoMode) {
      await Supabase.initialize(
        url: supabaseUrl,
        anonKey: supabaseAnonKey,
      );
    }
  }
  
  static SupabaseClient? get client => isDemoMode ? null : Supabase.instance.client;
}