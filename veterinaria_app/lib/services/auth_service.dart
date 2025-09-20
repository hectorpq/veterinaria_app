import '../models/usuario.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  Usuario? _usuarioActual;

  // Login con validación sencilla
  bool login(String email, String password) {
    if (email == "admin@mail.com" && password == "123456") {
      _usuarioActual = Usuario(
        nombre: "Dr. Juan Pérez",
        email: email,
        telefono: "987654321",
        especialidad: "Medicina General",
      );
      return true;
    }
    return false;
  }

  void logout() {
    _usuarioActual = null;
  }

  Usuario? get usuarioActual => _usuarioActual;

  bool get isLoggedIn => _usuarioActual != null;
}
