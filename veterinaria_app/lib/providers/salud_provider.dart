import 'package:flutter/material.dart';

class RegistroMedico {
  final String tipo; // Vacuna, Desparasitación, Tratamiento
  final String detalle; // Antirrábica, Parvovirus, etc.
  final DateTime fechaAplicacion;
  final DateTime? proximaAplicacion;
  final String veterinario;
  final String observaciones;

  RegistroMedico({
    required this.tipo,
    required this.detalle,
    required this.fechaAplicacion,
    this.proximaAplicacion,
    required this.veterinario,
    required this.observaciones,
  });
}

class SaludProvider with ChangeNotifier {
  final Map<String, List<RegistroMedico>> _historialPorMascota = {};

  Map<String, List<RegistroMedico>> get historial => _historialPorMascota;

  List<RegistroMedico> getHistorialMascota(String mascotaNombre) {
    return _historialPorMascota[mascotaNombre] ?? [];
  }

  void agregarRegistro(String mascotaNombre, RegistroMedico registro) {
    if (_historialPorMascota[mascotaNombre] == null) {
      _historialPorMascota[mascotaNombre] = [];
    }
    _historialPorMascota[mascotaNombre]!.add(registro);
    notifyListeners();
  }

  void editarRegistro(
      String mascotaNombre, RegistroMedico original, RegistroMedico nuevo) {
    final registros = _historialPorMascota[mascotaNombre];
    if (registros != null) {
      final index = registros.indexOf(original);
      if (index != -1) {
        registros[index] = nuevo;
        notifyListeners();
      }
    }
  }

  void eliminarRegistro(String mascotaNombre, RegistroMedico registro) {
    _historialPorMascota[mascotaNombre]?.remove(registro);
    notifyListeners();
  }
}
