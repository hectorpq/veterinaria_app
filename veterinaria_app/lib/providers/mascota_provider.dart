import 'dart:io';
import 'package:flutter/material.dart';

class Mascota {
  final String id; // 👈 identificador único
  final String nombre;
  final String especie;
  final String raza;
  final String edad;
  final File? foto;

  Mascota({
    required this.id,
    required this.nombre,
    required this.especie,
    required this.raza,
    required this.edad,
    this.foto,
  });

  // 👇 método para copiar con cambios (útil al editar)
  Mascota copyWith({
    String? id,
    String? nombre,
    String? especie,
    String? raza,
    String? edad,
    File? foto,
  }) {
    return Mascota(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      especie: especie ?? this.especie,
      raza: raza ?? this.raza,
      edad: edad ?? this.edad,
      foto: foto ?? this.foto,
    );
  }
}

class MascotaProvider with ChangeNotifier {
  final List<Mascota> _mascotas = [];

  List<Mascota> get mascotas => List.unmodifiable(_mascotas);

  void agregarMascota(Mascota mascota) {
    // 👇 aseguramos que siempre tenga id único
    final nueva = mascota.copyWith(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
    );
    _mascotas.add(nueva);
    notifyListeners();
  }

  void eliminarMascota(String id) {
    _mascotas.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  void editarMascota(String id, Mascota actualizado) {
    final index = _mascotas.indexWhere((m) => m.id == id);
    if (index != -1) {
      _mascotas[index] = actualizado.copyWith(id: id);
      notifyListeners();
    }
  }

  int get totalMascotas => _mascotas.length;

  Mascota? obtenerPorId(String id) {
    try {
      return _mascotas.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }
}
