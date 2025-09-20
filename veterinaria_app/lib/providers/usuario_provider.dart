import 'package:flutter/material.dart';
import '../models/usuario.dart';
import '../services/usuario_service.dart';

class UsuarioProvider with ChangeNotifier {
  final UsuarioService _usuarioService = UsuarioService();

  Usuario get usuario => _usuarioService.usuario;

  void actualizarUsuario(Usuario nuevoUsuario) {
    _usuarioService.actualizarUsuario(nuevoUsuario);
    notifyListeners();
  }

  void cambiarContrasena(String nuevaPass) {
    _usuarioService.cambiarContrasena(nuevaPass);
    notifyListeners();
  }
}
