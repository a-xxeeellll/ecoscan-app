import 'package:flutter/material.dart';

// PantallaDetalleContaminante: StatelessWidget porque solo muestra los
// datos que ya le llegaron por argumento, no tiene nada propio que
// cambie.
class PantallaDetalleContaminante extends StatelessWidget {
  const PantallaDetalleContaminante({super.key});

  // Diccionario con una explicación simple de cada contaminante, para
  // que cualquier persona (no solo alguien de Flutter) entienda qué
  // está viendo. Es un Map<String, String> normal, mismo tipo de dato
  // que ya usamos para pasar argumentos entre pantallas.
  static const Map<String, String> _explicaciones = {
    "PM2.5":
        "Son partículas muchísimo más pequeñas que un cabello humano. "
        "Son las más peligrosas porque pueden llegar hasta lo más profundo "
        "de los pulmones e incluso pasar a la sangre. Vienen del humo, "
        "combustión de vehículos e industrias.",
    "PM10":
        "Son partículas un poco más grandes que las PM2.5 (aún así, "
        "invisibles a simple vista): polvo, polen, cenizas y humo. "
        "Afectan sobre todo la nariz y garganta.",
    "Ozono (O3)":
        "Es un gas que, a nivel del suelo (no confundir con la capa de "
        "ozono en la atmósfera alta), se forma por la reacción de la luz "
        "solar con los gases de los vehículos e industrias. En niveles "
        "altos puede irritar los pulmones y dificultar la respiración.",
    "Índice AQI (US)":
        "Es un solo número que resume qué tan buena o mala está la "
        "calidad del aire en general, combinando todos los contaminantes. "
        "Entre más alto el número, peor está el aire.",
  };

  // Da una recomendación simple según el valor recibido.
  String _recomendacion(num valor) {
    if (valor <= 50) {
      return "Calidad del aire buena. No se requieren precauciones.";
    } else if (valor <= 100) {
      return "Calidad moderada. Personas sensibles deben tener precaución.";
    } else {
      return "Calidad del aire dañina. Se recomienda evitar actividades al aire libre.";
    }
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> item =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ??
        {"nombre": "Desconocido", "valor": 0, "unidad": ""};

    final num valor = item["valor"] is num ? item["valor"] as num : 0;
    final String nombre = item["nombre"];

    // Buscamos la explicación de este contaminante en el diccionario;
    // si no existe (por ejemplo, un nombre nuevo), mostramos un texto
    // por defecto en vez de dejarlo vacío.
    final String explicacion =
        _explicaciones[nombre] ??
        "No hay información adicional disponible para este dato.";

    return Scaffold(
      appBar: AppBar(
        title: Text(nombre),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.air, size: 70, color: Color(0xFF2E7D32)),
            const SizedBox(height: 16),
            Text(
              "${item["valor"]} ${item["unidad"]}",
              style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // Tarjeta con la explicación en lenguaje simple.
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F6F3),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "¿Qué es esto?",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    explicacion,
                    style: const TextStyle(fontSize: 14, height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Tarjeta con la recomendación según el valor.
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Recomendación",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _recomendacion(valor),
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Volver"),
            ),
          ],
        ),
      ),
    );
  }
}
