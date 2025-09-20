import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/mascota_provider.dart';

// Modelo de registro de salud
class RegistroSalud {
  final String tipoRegistro;
  final String detalle;
  final DateTime fechaAplicacion;
  final DateTime? proximaAplicacion;
  final String observaciones;

  RegistroSalud({
    required this.tipoRegistro,
    required this.detalle,
    required this.fechaAplicacion,
    this.proximaAplicacion,
    required this.observaciones,
  });
}

class SaludScreen extends StatefulWidget {
  const SaludScreen({super.key});

  @override
  State<SaludScreen> createState() => _SaludScreenState();
}

class _SaludScreenState extends State<SaludScreen> {
  Mascota? mascotaSeleccionada;
  final Map<Mascota, List<RegistroSalud>> historial = {};

  String tipoRegistro = "Vacuna";
  String? detalle;
  DateTime? fechaAplicacion;
  DateTime? proximaAplicacion;
  final TextEditingController observacionesController = TextEditingController();

  final List<String> vacunas = [
    "Antirrábica",
    "Parvovirus",
    "Moquillo",
    "Leptospirosis",
    "Hepatitis",
  ];

  final List<String> desparasitaciones = [
    "Interna",
    "Externa",
  ];

  final List<String> tratamientos = [
    "Antibióticos",
    "Cirugía",
    "Vitaminas",
  ];

  @override
  Widget build(BuildContext context) {
    final mascotas = context.watch<MascotaProvider>().mascotas;

    List<String> opciones = [];
    if (tipoRegistro == "Vacuna") {
      opciones = vacunas;
    } else if (tipoRegistro == "Desparasitación") {
      opciones = desparasitaciones;
    } else {
      opciones = tratamientos;
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Salud")),
      body: mascotas.isEmpty
          ? const Center(child: Text("No hay mascotas registradas"))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Selección de mascota
                DropdownButtonFormField<Mascota>(
                  value: mascotaSeleccionada,
                  items: mascotas
                      .map((m) => DropdownMenuItem(
                            value: m,
                            child: Text(m.nombre),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      mascotaSeleccionada = value;
                    });
                  },
                  decoration: const InputDecoration(
                    labelText: "Seleccionar mascota",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),

                if (mascotaSeleccionada != null) ...[
                  // Tipo de registro
                  DropdownButtonFormField<String>(
                    value: tipoRegistro,
                    items: const [
                      DropdownMenuItem(value: "Vacuna", child: Text("Vacuna")),
                      DropdownMenuItem(
                          value: "Desparasitación",
                          child: Text("Desparasitación")),
                      DropdownMenuItem(
                          value: "Tratamiento Médico",
                          child: Text("Tratamiento Médico")),
                    ],
                    onChanged: (value) {
                      setState(() {
                        tipoRegistro = value!;
                        detalle = null;
                      });
                    },
                    decoration: const InputDecoration(
                      labelText: "Tipo de registro",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Detalle
                  DropdownButtonFormField<String>(
                    value: detalle,
                    items: opciones
                        .map((op) =>
                            DropdownMenuItem(value: op, child: Text(op)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        detalle = value;
                      });
                    },
                    decoration: const InputDecoration(
                      labelText: "Detalle",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Fecha aplicación
                  ListTile(
                    title: Text(
                      fechaAplicacion != null
                          ? "Fecha: ${fechaAplicacion!.toLocal().toString().split(' ')[0]}"
                          : "Seleccionar fecha de aplicación",
                    ),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: fechaAplicacion ?? DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) {
                        setState(() {
                          fechaAplicacion = picked;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 16),

                  // Próxima aplicación
                  ListTile(
                    title: Text(
                      proximaAplicacion != null
                          ? "Próxima: ${proximaAplicacion!.toLocal().toString().split(' ')[0]}"
                          : "Seleccionar próxima aplicación",
                    ),
                    trailing: const Icon(Icons.calendar_month),
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: proximaAplicacion ?? DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) {
                        setState(() {
                          proximaAplicacion = picked;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 16),

                  // Observaciones
                  TextField(
                    controller: observacionesController,
                    decoration: const InputDecoration(
                      labelText: "Observaciones",
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 24),

                  // Botón guardar
                  ElevatedButton.icon(
                    onPressed: () {
                      if (detalle == null || fechaAplicacion == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                                  Text("Completa los campos obligatorios")),
                        );
                        return;
                      }

                      final registro = RegistroSalud(
                        tipoRegistro: tipoRegistro,
                        detalle: detalle!,
                        fechaAplicacion: fechaAplicacion!,
                        proximaAplicacion: proximaAplicacion,
                        observaciones: observacionesController.text,
                      );

                      historial.putIfAbsent(mascotaSeleccionada!, () => []);
                      historial[mascotaSeleccionada!]!.add(registro);

                      setState(() {
                        detalle = null;
                        fechaAplicacion = null;
                        proximaAplicacion = null;
                        observacionesController.clear();
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Registro guardado")),
                      );
                    },
                    icon: const Icon(Icons.save),
                    label: const Text("Guardar registro"),
                  ),
                  const SizedBox(height: 20),

                  // Historial
                  Text(
                    "Historial de ${mascotaSeleccionada!.nombre}",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  if (historial[mascotaSeleccionada] != null &&
                      historial[mascotaSeleccionada]!.isNotEmpty)
                    ...historial[mascotaSeleccionada]!
                        .map(
                          (r) => Card(
                            child: ListTile(
                              title: Text("${r.tipoRegistro} - ${r.detalle}"),
                              subtitle: Text(
                                  "Aplicación: ${r.fechaAplicacion.toLocal().toString().split(' ')[0]}\n"
                                  "Próxima: ${r.proximaAplicacion != null ? r.proximaAplicacion!.toLocal().toString().split(' ')[0] : "N/A"}\n"
                                  "Obs: ${r.observaciones}"),
                            ),
                          ),
                        )
                        .toList()
                  else
                    const Text("No hay registros todavía."),
                ]
              ],
            ),
    );
  }
}
