import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/mascotas_screen.dart';
import 'screens/salud_screen.dart';
import 'screens/perfil_screen.dart';
import 'theme/app_theme.dart';
import 'utils/constants.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Veterinaria App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: Routes.login,
      routes: {
        Routes.login: (context) => const LoginScreen(),
        Routes.home: (context) => const HomePage(),
        Routes.mascotas: (context) => const MascotasScreen(),
        Routes.salud: (context) => const SaludScreen(),
        Routes.perfil: (context) => const PerfilScreen(),
      },
    );
  }
}
