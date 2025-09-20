import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/usuario_provider.dart';
import 'providers/mascota_provider.dart';
import 'providers/salud_provider.dart';
import 'screens/home_screen.dart'; // ✅ archivo real con HomePage

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => UsuarioProvider()),
        ChangeNotifierProvider(create: (_) => MascotaProvider()),
        ChangeNotifierProvider(create: (_) => SaludProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vet App',
      debugShowCheckedModeBanner: false,
      home: HomePage(), // ✅ corregido (sin const)
    );
  }
}
