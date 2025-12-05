import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_profile.dart';
import '../services/supabase_config.dart';

final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<UserProfile?>>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<AsyncValue<UserProfile?>> {
  AuthNotifier() : super(const AsyncValue.loading()) {
    _init();
  }

  void _init() {
    _checkAuthState();
  }

  Future<void> _checkAuthState() async {
    try {
      final session = SupabaseService.client.auth.currentSession;
      if (session != null) {
        await _loadUserProfile(session.user.id);
      } else {
        state = const AsyncValue.data(null);
      }
    } catch (e) {
      state = const AsyncValue.data(null);
    }
  }

  Future<void> _loadUserProfile(String userId) async {
    try {
      final response = await SupabaseService.client
          .from('profiles')
          .select()
          .eq('id', userId)
          .single();
      
      final user = UserProfile.fromJson(response);
      state = AsyncValue.data(user);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> signUp(String email, String password, String fullName, String? jurusan) async {
    state = const AsyncValue.loading();
    
    try {
      // Sign up dengan Supabase Auth
      final response = await SupabaseService.client.auth.signUp(
        email: email,
        password: password,
      );
      
      if (response.user != null) {
        // Debug: Print user ID
        print('User created with ID: ${response.user!.id}');
        
        // Buat profile di database
        final profileData = {
          'id': response.user!.id,
          'email': email,
          'full_name': fullName,
          'jurusan': jurusan,
        };
        
        print('Inserting profile data: $profileData');
        
        final insertResponse = await SupabaseService.client
            .from('profiles')
            .insert(profileData)
            .select();
        
        print('Insert response: $insertResponse');
        
        final user = UserProfile(
          id: response.user!.id,
          email: email,
          fullName: fullName,
          jurusan: jurusan,
          createdAt: DateTime.now(),
        );
        
        state = AsyncValue.data(user);
      }
    } catch (e) {
      print('SignUp Error: $e');
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> signIn(String email, String password) async {
    state = const AsyncValue.loading();
    
    try {
      // Sign in dengan Supabase Auth
      final response = await SupabaseService.client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      
      if (response.user != null) {
        await _loadUserProfile(response.user!.id);
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> signOut() async {
    await SupabaseService.client.auth.signOut();
    state = const AsyncValue.data(null);
  }

  Future<void> updateProfile(UserProfile updatedUser) async {
    try {
      await SupabaseService.client
          .from('profiles')
          .update({
            'full_name': updatedUser.fullName,
            'jurusan': updatedUser.jurusan,
          })
          .eq('id', updatedUser.id);
      
      state = AsyncValue.data(updatedUser);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }
}