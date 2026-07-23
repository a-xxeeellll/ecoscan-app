import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() => runApp(const EcoScanApp());

class EcoScanApp extends StatelessWidget {
  const EcoScanApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Rutas nombradas. "/" es el Login porque es lo primero
    // que debe ver el usuario al abrir la app.
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "EcoScan",
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: "/",
      routes: {
        "/": (context) => const PantallaLogin(),
        "/inicio": (context) => const PantallaInicio(),
      },
    );
  }
}
