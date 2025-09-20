import '../models/usuario.dart';

class UsuarioService {
  static final UsuarioService _instance = UsuarioService._internal();
  factory UsuarioService() => _instance;
  UsuarioService._internal();

  Usuario _usuario = Usuario(
    nombre: "Dr. Juan Pérez",
    email: "juanperez@mail.com",
    telefono: "987654321",
    especialidad: "Medicina General",
  );

  Usuario get usuario => _usuario;

  void actualizarUsuario(Usuario nuevoUsuario) {
    _usuario = nuevoUsuario;
  }

  void cambiarContrasena(String nuevaPass) {
    // Aquí podrías guardar la pass en BD/secure storage
    print("Contraseña actualizada: $nuevaPass");
  }
}
