import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../providers/mascota_provider.dart';

class MascotasScreen extends StatefulWidget {
  const MascotasScreen({Key? key}) : super(key: key);

  @override
  State<MascotasScreen> createState() => _MascotasScreenState();
}

class _MascotasScreenState extends State<MascotasScreen> {
  final _formKey = GlobalKey<FormState>();

  File? _imagen;
  final _nombreController = TextEditingController();
  final _razaController = TextEditingController();
  final _edadController = TextEditingController();
  String? _especieSeleccionada;
  Mascota? _mascotaEditando;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imagen = File(pickedFile.path);
      });
    }
  }

  void _guardarMascota(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      final mascota = Mascota(
        id: _mascotaEditando?.id ?? "", // id se genera en el provider
        nombre: _nombreController.text,
        especie: _especieSeleccionada ?? "Desconocida",
        raza: _razaController.text,
        edad: _edadController.text,
        foto: _imagen,
      );

      final provider = Provider.of<MascotaProvider>(context, listen: false);

      if (_mascotaEditando == null) {
        provider.agregarMascota(mascota);
      } else {
        provider.editarMascota(_mascotaEditando!.id, mascota);
      }

      Navigator.pop(context);
    }
  }

  void _mostrarFormulario(BuildContext context, {Mascota? mascota}) {
    if (mascota != null) {
      // Editar mascota
      _mascotaEditando = mascota;
      _nombreController.text = mascota.nombre;
      _razaController.text = mascota.raza;
      _edadController.text = mascota.edad;
      _especieSeleccionada = mascota.especie;
      _imagen = mascota.foto;
    } else {
      // Nueva mascota
      _mascotaEditando = null;
      _nombreController.clear();
      _razaController.clear();
      _edadController.clear();
      _especieSeleccionada = null;
      _imagen = null;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Imagen
                  GestureDetector(
                    onTap: _pickImage,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.teal,
                      backgroundImage:
                          _imagen != null ? FileImage(_imagen!) : null,
                      child: _imagen == null
                          ? const Icon(Icons.camera_alt,
                              size: 40, color: Colors.white)
                          : null,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Nombre
                  TextFormField(
                    controller: _nombreController,
                    decoration: _inputDecoration("Nombre de la mascota"),
                    validator: (value) => value == null || value.isEmpty
                        ? "Ingrese un nombre"
                        : null,
                  ),
                  const SizedBox(height: 12),

                  // Especie
                  DropdownButtonFormField<String>(
                    value: _especieSeleccionada,
                    decoration: _inputDecoration("Especie"),
                    items: ["Perro", "Gato", "Ave", "Conejo", "Otro"]
                        .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _especieSeleccionada = value;
                      });
                    },
                    validator: (value) =>
                        value == null ? "Seleccione una especie" : null,
                  ),
                  const SizedBox(height: 12),

                  // Raza
                  TextFormField(
                    controller: _razaController,
                    decoration: _inputDecoration("Raza"),
                    validator: (value) => value == null || value.isEmpty
                        ? "Ingrese la raza"
                        : null,
                  ),
                  const SizedBox(height: 12),

                  // Edad
                  TextFormField(
                    controller: _edadController,
                    keyboardType: TextInputType.number,
                    decoration: _inputDecoration("Edad (años)"),
                    validator: (value) => value == null || value.isEmpty
                        ? "Ingrese la edad"
                        : null,
                  ),
                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () => _guardarMascota(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      _mascotaEditando == null
                          ? "Guardar Mascota"
                          : "Actualizar Mascota",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.white24),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.teal),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mascotas = context.watch<MascotaProvider>().mascotas;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mis Mascotas"),
        backgroundColor: Colors.teal.shade900,
      ),
      backgroundColor: Colors.black87,
      body: Column(
        children: [
          // Total de mascotas
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "Total de Mascotas: ${mascotas.length}",
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: mascotas.length,
              itemBuilder: (context, index) {
                final mascota = mascotas[index];
                return Card(
                  color: Colors.grey[850],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 28,
                      backgroundImage: mascota.foto != null
                          ? FileImage(mascota.foto!)
                          : const AssetImage("assets/default_pet.png")
                              as ImageProvider,
                    ),
                    title: Text(
                      mascota.nombre,
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    subtitle: Text(
                      "${mascota.especie} • ${mascota.raza} • ${mascota.edad} años",
                      style: const TextStyle(color: Colors.white70),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon:
                              const Icon(Icons.edit, color: Colors.blueAccent),
                          onPressed: () =>
                              _mostrarFormulario(context, mascota: mascota),
                        ),
                        IconButton(
                          icon:
                              const Icon(Icons.delete, color: Colors.redAccent),
                          onPressed: () {
                            context
                                .read<MascotaProvider>()
                                .eliminarMascota(mascota.id);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: () => _mostrarFormulario(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
