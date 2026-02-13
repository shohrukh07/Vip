import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final authProvider = NotifierProvider<AuthNotifier, bool>(AuthNotifier.new);

class AuthNotifier extends Notifier<bool> {
  @override
  bool build() {
    _checkAuth();
    return false; // Initial state
  }

  Future<void> _checkAuth() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool('isAuthenticated') ?? false;
  }

  Future<void> login(String username, String password) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    if (username.isNotEmpty && password.isNotEmpty) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isAuthenticated', true);
      await prefs.setString('username', username);
      state = true;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isAuthenticated');
    await prefs.remove('username');
    state = false;
  }
}