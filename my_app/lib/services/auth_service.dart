import 'package:flutter/material.dart';

class AuthService {
  AuthService._();
  static final instance = AuthService._();

  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  Future<void> login() async {
    _isLoggedIn = true;
  }

  Future<void> logout() async {
    _isLoggedIn = false;
  }
}
