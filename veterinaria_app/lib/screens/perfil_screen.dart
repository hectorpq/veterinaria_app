import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';

class PerfilScreen extends StatefulWidget {
  const PerfilScreen({super.key});

  @override
  State<PerfilScreen> createState() => _PerfilScreenState();
}

class _PerfilScreenState extends State<PerfilScreen> {
  final nombreCtrl = TextEditingController(text: "Dr. Juan Pérez");
  final emailCtrl = TextEditingController(text: "juanperez@mail.com");
  final telCtrl = TextEditingController(text: "987654321");
  final espCtrl = TextEditingController(text: "Medicina General");
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("👨‍⚕️ Perfil")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(controller: nombreCtrl, label: "Nombre completo"),
            const SizedBox(height: 12),
            CustomTextField(controller: emailCtrl, label: "Correo electrónico"),
            const SizedBox(height: 12),
            CustomTextField(controller: telCtrl, label: "Teléfono (opcional)"),
            const SizedBox(height: 12),
            CustomTextField(controller: espCtrl, label: "Especialidad"),
            const SizedBox(height: 12),
            CustomTextField(
                controller: passCtrl, label: "Contraseña", obscureText: true),
            const SizedBox(height: 20),
            CustomButton(
              text: "Guardar cambios",
              onPressed: () {},
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: "Cerrar sesión",
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/login');
              },
            ),
          ],
        ),
      ),
    );
  }
}
