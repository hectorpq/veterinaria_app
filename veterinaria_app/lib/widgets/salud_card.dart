import 'package:flutter/material.dart';

class SaludCard extends StatelessWidget {
  final String tipo;
  final String descripcion;
  final String fecha;

  const SaludCard({
    super.key,
    required this.tipo,
    required this.descripcion,
    required this.fecha,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: const Icon(Icons.vaccines),
        title: Text("$tipo - $descripcion"),
        subtitle: Text("Fecha: $fecha"),
        trailing: IconButton(
          icon: const Icon(Icons.edit),
          onPressed: () {},
        ),
      ),
    );
  }
}
