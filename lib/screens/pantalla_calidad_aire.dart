import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../servicios/api_service.dart';

// PantallaCalidadAire: StatefulWidget porque necesita recordar la
// ubicación, los datos de la API y si está cargando.
class PantallaCalidadAire extends StatefulWidget {
  const PantallaCalidadAire({super.key});

  @override
  State<PantallaCalidadAire> createState() => _PantallaCalidadAireState();
}

class _PantallaCalidadAireState extends State<PantallaCalidadAire> {
  final ApiService _apiService = ApiService();

  bool _cargando = true;
  String? _errorMensaje;
  Map<String, dynamic>? _datosAire;
  String _ubicacionTexto = "Obteniendo ubicación...";

  @override
  void initState() {
    super.initState();
    _cargarCalidadAire();
  }

  Future<void> _cargarCalidadAire() async {
    setState(() {
      _cargando = true;
      _errorMensaje = null;
    });

    try {
      // ── Mismo bloque de permisos de ubicación que en
      // CaptureActivityScreen (proyecto de cámara+GPS) ──
      bool servicioActivo = await Geolocator.isLocationServiceEnabled();
      if (!servicioActivo) {
        throw 'El servicio de GPS está desactivado en el dispositivo.';
      }

      LocationPermission permiso = await Geolocator.checkPermission();
      if (permiso == LocationPermission.denied) {
        permiso = await Geolocator.requestPermission();
        if (permiso == LocationPermission.denied) {
          throw 'Permiso de ubicación denegado por el usuario.';
        }
      }

      if (permiso == LocationPermission.deniedForever) {
        throw 'Permiso denegado permanentemente. Ve a ajustes para activarlo.';
      }

      // Obtenemos la posición actual, igual que en la captura de
      // evidencia georreferenciada.
      Position posicion = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // ── Con la ubicación real, consultamos la API ──
      final Map<String, dynamic> datos = await _apiService.obtenerCalidadAire(
        latitud: posicion.latitude,
        longitud: posicion.longitude,
      );

      setState(() {
        _datosAire = datos;
        _ubicacionTexto =
            "Lat: ${posicion.latitude.toStringAsFixed(4)}, Lon: ${posicion.longitude.toStringAsFixed(4)}";
      });
    } catch (e) {
      setState(() => _errorMensaje = e.toString());
    } finally {
      setState(() => _cargando = false);
    }
  }

  List<Map<String, dynamic>> get _listaContaminantes {
    if (_datosAire == null) return [];
    return [
      {"nombre": "PM2.5", "valor": _datosAire!["pm2_5"], "unidad": "µg/m³"},
      {"nombre": "PM10", "valor": _datosAire!["pm10"], "unidad": "µg/m³"},
      {
        "nombre": "Ozono (O3)",
        "valor": _datosAire!["ozone"],
        "unidad": "µg/m³",
      },
      {
        "nombre": "Índice AQI (US)",
        "valor": _datosAire!["us_aqi"],
        "unidad": "",
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calidad del Aire"),
        backgroundColor: const Color(0xFF2E7D32),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _cargarCalidadAire,
          ),
        ],
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _errorMensaje != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text(
                  _errorMensaje!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text(
                    "📍 $_ubicacionTexto",
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _listaContaminantes.length,
                    itemBuilder: (context, index) {
                      final item = _listaContaminantes[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: const Icon(
                            Icons.air,
                            color: Color(0xFF2E7D32),
                          ),
                          title: Text(item["nombre"]),
                          subtitle: Text("${item["valor"]} ${item["unidad"]}"),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              "/detalle-contaminante",
                              arguments: item,
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
