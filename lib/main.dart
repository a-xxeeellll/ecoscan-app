import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/pantalla_calidad_aire.dart';
import 'screens/pantalla_detalle_contaminante.dart';
import 'screens/pantalla_nuevo_reporte.dart';
import 'screens/pantalla_lista_reportes.dart';
import 'screens/pantalla_detalle_reporte.dart';
import 'screens/pantalla_mapa.dart';

void main() => runApp(const EcoScanApp());

class EcoScanApp extends StatelessWidget {
  const EcoScanApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Rutas nombradas, mismo patrón que "Clima del Mundo" y el
    // ejercicio del contador. "/" es el Login porque es lo primero
    // que debe ver el usuario al abrir la app.
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "EcoScan",
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: "/",
      routes: {
        "/": (context) => const PantallaLogin(),
        "/inicio": (context) => const PantallaInicio(),
        "/calidad-aire": (context) => const PantallaCalidadAire(),
        "/detalle-contaminante": (context) => const PantallaDetalleContaminante(),
        "/nuevo-reporte": (context) => const PantallaNuevoReporte(),
        "/lista-reportes": (context) => const PantallaListaReportes(),
        "/detalle-reporte": (context) => const PantallaDetalleReporte(),
        "/mapa": (context) => const PantallaMapa(),
      },
    );
  }
}