import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthService extends ChangeNotifier {
  final List<UserModel> _users = [];
  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<String?> register(String email, String password, String name) async {
    _setLoading(true);
    await Future.delayed(const Duration(seconds: 1));

    final exists = _users.any((u) => u.email.toLowerCase() == email.toLowerCase());
    if (exists) {
      _setLoading(false);
      return 'Email is already registered.';
    }

    _users.add(UserModel(email: email, password: password, name: name));
    _setLoading(false);
    return null;
  }

  Future<String?> login(String email, String password) async {
    _setLoading(true);
    await Future.delayed(const Duration(seconds: 1));

    try {
      final user = _users.firstWhere(
            (u) => u.email.toLowerCase() == email.toLowerCase() && u.password == password,
      );
      _currentUser = user;
      _setLoading(false);
      return null;
    } catch (_) {
      _setLoading(false);
      return 'Invalid email or password.';
    }
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}