class Salud {
  final String tipo;
  final String descripcion;
  final DateTime fechaAplicacion;
  final DateTime? proximaAplicacion;
  final String veterinario;
  final String? observaciones;

  Salud({
    required this.tipo,
    required this.descripcion,
    required this.fechaAplicacion,
    this.proximaAplicacion,
    required this.veterinario,
    this.observaciones,
  });
}
