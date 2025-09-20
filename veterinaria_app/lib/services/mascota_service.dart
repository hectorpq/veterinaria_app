import '../models/mascota.dart';

class MascotaService {
  // Singleton
  static final MascotaService _instance = MascotaService._internal();
  factory MascotaService() => _instance;
  MascotaService._internal();

  final List<Mascota> _mascotas = [];

  List<Mascota> get mascotas => List.unmodifiable(_mascotas);

  void agregarMascota(Mascota mascota) {
    _mascotas.add(mascota);
  }

  void eliminarMascota(Mascota mascota) {
    _mascotas.remove(mascota);
  }

  int totalMascotas() => _mascotas.length;
}
