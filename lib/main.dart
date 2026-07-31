import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/pantalla_calidad_aire.dart';
import 'screens/pantalla_detalle_contaminante.dart';

void main() => runApp(const EcoScanApp());

class EcoScanApp extends StatelessWidget {
  const EcoScanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "EcoScan",
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: "/",
      routes: {
        "/": (context) => const PantallaLogin(),
        "/inicio": (context) => const PantallaInicio(),
        "/calidad-aire": (context) => const PantallaCalidadAire(),
        "/detalle-contaminante": (context) =>
            const PantallaDetalleContaminante(),
      },
    );
  }
}
