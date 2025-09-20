import 'package:flutter/material.dart';

class MascotaCard extends StatelessWidget {
  final String nombre;
  final String especie;
  final VoidCallback? onDelete;

  const MascotaCard({
    super.key,
    required this.nombre,
    required this.especie,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: const Icon(Icons.pets),
        title: Text(nombre),
        subtitle: Text("Especie: $especie"),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
