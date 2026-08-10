import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as ll;
import '../servicios/reportes_service.dart';

class PantallaMapa extends StatelessWidget {
  const PantallaMapa({super.key});

  @override
  Widget build(BuildContext context) {
    final reportes = ReportesService().obtenerReportes();

    // Si no hay reportes todavía, centra el mapa en Querétaro.
    final ll.LatLng centro = reportes.isEmpty
        ? const ll.LatLng(20.5888, -100.3899)
        : ll.LatLng(reportes.first["latitud"], reportes.first["longitud"]);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mapa de Reportes"),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: FlutterMap(
        options: MapOptions(initialCenter: centro, initialZoom: 13),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.ecoscan.app',
          ),
          MarkerLayer(
            markers: reportes.map((reporte) {
              return Marker(
                point: ll.LatLng(reporte["latitud"], reporte["longitud"]),
                width: 40,
                height: 40,
                child: const Icon(Icons.location_on, color: Colors.red, size: 36),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}