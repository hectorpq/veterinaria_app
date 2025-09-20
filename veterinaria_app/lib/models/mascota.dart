class Mascota {
  final String id;
  final String nombre;
  final String especie;
  final String raza;
  final int edad;
  final String? foto;

  Mascota({
    required this.id,
    required this.nombre,
    required this.especie,
    required this.raza,
    required this.edad,
    this.foto,
  });
}
