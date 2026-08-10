import 'dart:io';
import 'package:flutter/material.dart';

class PantallaDetalleReporte extends StatelessWidget {
  const PantallaDetalleReporte({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> reporte =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle del Reporte"),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.file(
                File(reporte["foto"]),
                height: 220,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Categoría",
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),
            Text(
              reporte["categoria"],
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              "Descripción",
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),
            Text(reporte["descripcion"]),
            const SizedBox(height: 16),
            const Text(
              "Fecha",
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),
            Text("${reporte["fecha"]}  ${reporte["hora"]}"),
            const SizedBox(height: 16),
            const Text(
              "Ubicación",
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),
            Text("${reporte["latitud"]}, ${reporte["longitud"]}"),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, "/mapa", arguments: reporte);
              },
              icon: const Icon(Icons.map),
              label: const Text("Ver en mapa"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
