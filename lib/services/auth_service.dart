// lib/services/auth_service.dart

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';

class AuthService extends ChangeNotifier {
  final _supabase = Supabase.instance.client;

  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;

  bool get isLoggedIn => _supabase.auth.currentUser != null;

  AuthService() {
    _init();
  }

  Future<void> _init() async {
    if (_supabase.auth.currentUser != null) {
      await _loadCurrentUser();
    }
    _supabase.auth.onAuthStateChange.listen((data) async {
      if (data.event == AuthChangeEvent.signedIn) {
        await _loadCurrentUser();
      } else if (data.event == AuthChangeEvent.signedOut) {
        _currentUser = null;
        notifyListeners();
      }
    });
  }

  Future<void> _loadCurrentUser() async {
    final authUser = _supabase.auth.currentUser;
    if (authUser == null) return;

    try {
      final data = await _supabase
          .from('profiles')
          .select()
          .eq('id', authUser.id)
          .single();

      _currentUser = UserModel.fromMap(data);
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading user: $e');
    }
  }

  // ── REGISTER ──────────────────────────────────────────────
  Future<String?> register(String name, String email, String password) async {
    try {
      await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {'name': name},
      );
      await _loadCurrentUser();
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  // ── LOGIN ─────────────────────────────────────────────────
  Future<String?> login(String email, String password) async {
    try {
      await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      await _loadCurrentUser();
      return null;
    } catch (e) {
      return 'Invalid email or password.';
    }
  }

  // ── LOGOUT ────────────────────────────────────────────────
  Future<void> logout() async {
    await _supabase.auth.signOut();
    _currentUser = null;
    notifyListeners();
  }

  // ── RESET PASSWORD ────────────────────────────────────────
  Future<String?> resetPassword(String email) async {
    try {
      await _supabase.auth.resetPasswordForEmail(email);
      return null;
    } catch (e) {
      return 'Could not send reset email.';
    }
  }

  // ── UPDATE PROFILE ────────────────────────────────────────
  Future<String?> updateProfile({
    String? name,
    String? phone,
    String? university,
    String? degree,
    String? department,
    String? semester,
    String? cgpa,
    String? linkedin,
    String? github,
  }) async {
    final user = _supabase.auth.currentUser;
    if (user == null) return 'Not logged in.';

    try {
      final updates = <String, dynamic>{
        'updated_at': DateTime.now().toIso8601String(),
      };
      if (name != null)        updates['name'] = name;
      if (phone != null)       updates['phone'] = phone;
      if (university != null)  updates['university'] = university;
      if (degree != null)      updates['degree'] = degree;
      if (department != null)  updates['department'] = department;
      if (semester != null)    updates['semester'] = semester;
      if (cgpa != null)        updates['cgpa'] = cgpa;
      if (linkedin != null)    updates['linkedin'] = linkedin;
      if (github != null)      updates['github'] = github;

      await _supabase
          .from('profiles')
          .update(updates)
          .eq('id', user.id);

      await _loadCurrentUser(); // refresh local state
      return null;
    } catch (e) {
      return 'Could not save profile. Please try again.';
    }
  }
}