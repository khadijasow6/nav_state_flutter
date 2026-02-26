import 'package:flutter/material.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthProvider extends ChangeNotifier {
  AuthStatus _status = AuthStatus.unauthenticated;

  bool get isAuthenticated => _status == AuthStatus.authenticated;
  AuthStatus get status => _status;

  Future<void> login(String email, String password) async {
    // Simulation login
    await Future.delayed(const Duration(milliseconds: 800));
    _status = AuthStatus.authenticated;
    notifyListeners();
  }

  void logout() {
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }
}