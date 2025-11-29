import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_profile.dart';
import '../services/local_storage_service.dart';

final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<UserProfile?>>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<AsyncValue<UserProfile?>> {
  AuthNotifier() : super(const AsyncValue.loading()) {
    _init();
  }

  void _init() {
    final currentUserId = LocalStorageService.users.get('currentUser');
    if (currentUserId != null) {
      final userData = LocalStorageService.users.get(currentUserId);
      if (userData != null) {
        final user = UserProfile.fromJson(Map<String, dynamic>.from(userData));
        state = AsyncValue.data(user);
        return;
      }
    }
    state = const AsyncValue.data(null);
  }

  Future<void> signUp(String email, String password, String fullName, String? jurusan) async {
    state = const AsyncValue.loading();
    
    try {
      // Cek apakah email sudah terdaftar
      final existingUser = LocalStorageService.users.get(email);
      if (existingUser != null) {
        throw Exception('Email sudah terdaftar');
      }
      
      final userId = DateTime.now().millisecondsSinceEpoch.toString();
      final user = UserProfile(
        id: userId,
        email: email,
        fullName: fullName,
        jurusan: jurusan,
        avatarPath: null,
        createdAt: DateTime.now(),
      );
      
      // Simpan user data
      await LocalStorageService.users.put(email, user.toJson());
      await LocalStorageService.users.put('currentUser', email);
      
      state = AsyncValue.data(user);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> signIn(String email, String password) async {
    state = const AsyncValue.loading();
    
    try {
      final userData = LocalStorageService.users.get(email);
      if (userData == null) {
        throw Exception('Email tidak terdaftar');
      }
      
      final user = UserProfile.fromJson(Map<String, dynamic>.from(userData));
      await LocalStorageService.users.put('currentUser', email);
      
      state = AsyncValue.data(user);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> signOut() async {
    await LocalStorageService.users.delete('currentUser');
    state = const AsyncValue.data(null);
  }

  Future<void> updateProfile(UserProfile updatedUser) async {
    try {
      await LocalStorageService.users.put(updatedUser.email, updatedUser.toJson());
      state = AsyncValue.data(updatedUser);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }
}