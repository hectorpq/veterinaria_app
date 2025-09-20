import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../models/usuario.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();

  Usuario? get usuario => _authService.usuarioActual;
  bool get isLoggedIn => _authService.isLoggedIn;

  bool login(String email, String password) {
    final result = _authService.login(email, password);
    notifyListeners();
    return result;
  }

  void logout() {
    _authService.logout();
    notifyListeners();
  }
}
