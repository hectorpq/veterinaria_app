import '../models/salud.dart';

class SaludService {
  static final SaludService _instance = SaludService._internal();
  factory SaludService() => _instance;
  SaludService._internal();

  final Map<String, List<Salud>> _historialPorMascota = {};

  List<Salud> obtenerHistorial(String nombreMascota) {
    return _historialPorMascota[nombreMascota] ?? [];
  }

  void agregarRegistro(String nombreMascota, Salud registro) {
    _historialPorMascota.putIfAbsent(nombreMascota, () => []);
    _historialPorMascota[nombreMascota]!.add(registro);
  }

  void eliminarRegistro(String nombreMascota, Salud registro) {
    _historialPorMascota[nombreMascota]?.remove(registro);
  }
}
