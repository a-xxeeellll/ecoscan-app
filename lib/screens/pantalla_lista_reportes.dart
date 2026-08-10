import 'package:flutter/material.dart';
import '../servicios/reportes_service.dart';

class PantallaListaReportes extends StatefulWidget {
  const PantallaListaReportes({super.key});

  @override
  State<PantallaListaReportes> createState() => _PantallaListaReportesState();
}

class _PantallaListaReportesState extends State<PantallaListaReportes> {
  final ReportesService _reportesService = ReportesService();

  IconData _iconoPorCategoria(String categoria) {
    switch (categoria) {
      case "Basura":
        return Icons.delete_outline;
      case "Bache":
        return Icons.warning_amber_rounded;
      case "Luminaria dañada":
        return Icons.lightbulb_outline;
      case "Fuga de agua":
        return Icons.water_drop_outlined;
      case "Graffiti":
        return Icons.brush_outlined;
      case "Árbol caído":
        return Icons.park_outlined;
      default:
        return Icons.report_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final reportes = _reportesService.obtenerReportes();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Reportes Registrados"),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: reportes.isEmpty
          ? const Center(child: Text("Todavía no hay reportes registrados."))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: reportes.length,
              itemBuilder: (context, index) {
                final reporte = reportes[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Icon(
                      _iconoPorCategoria(reporte["categoria"]),
                      color: const Color(0xFF2E7D32),
                    ),
                    title: Text(reporte["categoria"]),
                    subtitle: Text(
                      "${reporte["fecha"]}  •  ${reporte["descripcion"]}",
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        "/detalle-reporte",
                        arguments: reporte,
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
