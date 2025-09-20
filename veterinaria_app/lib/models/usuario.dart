class Usuario {
  final String nombre;
  final String email;
  final String? telefono;
  final String? especialidad;

  Usuario({
    required this.nombre,
    required this.email,
    this.telefono,
    this.especialidad,
  });
}
