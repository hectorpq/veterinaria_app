import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🔑 Login")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomTextField(controller: emailCtrl, label: "Usuario/Email"),
            const SizedBox(height: 12),
            CustomTextField(
              controller: passCtrl,
              label: "Contraseña",
              obscureText: true,
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: "Ingresar",
              onPressed: () {
                Navigator.pushReplacementNamed(context, Routes.home);
              },
            ),
            TextButton(
              onPressed: () {},
              child: const Text("¿Olvidaste tu contraseña?"),
            ),
          ],
        ),
      ),
    );
  }
}
