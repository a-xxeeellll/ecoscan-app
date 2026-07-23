import 'package:flutter/material.dart';
import '../servicios/session_service.dart';

// PantallaInicio. StatelessWidget por ahora: el total de reportes
// todavía es un valor fijo, porque sqflite aún no está conectado.
// El único estado real de esta pantalla (la sesión) vive en
// SessionService / shared_preferences, no en el widget.
//
class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  // Mismo patrón de _cerrarSesion() en clases pasadas para borrar
  // shared_preferences y regresar a la pantalla de Login.
  Future<void> _cerrarSesion(BuildContext context) async {
    await SessionService().cerrarSesion();
    // ignore: use_build_context_synchronously
    Navigator.pushReplacementNamed(context, "/");
  }

  @override
  Widget build(BuildContext context) {
    const int totalReportes = 18; // dato de ejemplo

    return Scaffold(
      appBar: AppBar(
        title: const Text("EcoScan"),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Cerrar sesión",
            onPressed: () => _cerrarSesion(context),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.eco, size: 70, color: Colors.green),
            const SizedBox(height: 16),
            const Text("Total de reportes:", style: TextStyle(fontSize: 18)),
            const Text(
              "$totalReportes",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {
                // TODO: navegar a la pantalla "Lista de Reportes".
              },
              icon: const Icon(Icons.list, color: Colors.white),
              label: const Text(
                "Ver Reportes",
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                // TODO: navegar a la pantalla "Mapa".
              },
              icon: const Icon(Icons.map, color: Colors.white),
              label: const Text(
                "Ver Mapa",
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: navegar a la pantalla "Nuevo Reporte".
        },
        backgroundColor: Colors.green,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
